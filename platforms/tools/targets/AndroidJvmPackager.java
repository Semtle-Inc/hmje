/* Toolchain-owned, offline Android Java/AAR packaging. Dependency code is never
 * loaded by this host process. Only SDK executables named by the coordinator run. */
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.zip.*;
import javax.xml.XMLConstants;
import javax.xml.parsers.*;
import javax.xml.transform.*;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.*;

public final class AndroidJvmPackager {
    static final String ANDROID="http://schemas.android.com/apk/res/android", TOOLS="http://schemas.android.com/tools";
    static final long MAX_ARCHIVE=128L<<20, MAX_EXPANDED=512L<<20;
    static final int MAX_ENTRIES=100000;
    static void fail(String s) { throw new IllegalArgumentException("Android Java 의존성: "+s); }
    static String read(Path p) throws IOException { return new String(Files.readAllBytes(p),StandardCharsets.UTF_8); }
    static void write(Path p,String s) throws IOException { Files.createDirectories(p.getParent());Files.write(p,s.getBytes(StandardCharsets.UTF_8)); }
    static String sha(Path p) throws Exception { MessageDigest d=MessageDigest.getInstance("SHA-256");try(InputStream in=Files.newInputStream(p)){byte[] b=new byte[65536];int n;while((n=in.read(b))>=0)d.update(b,0,n);}StringBuilder s=new StringBuilder();for(byte b:d.digest())s.append(String.format("%02x",b&255));return s.toString(); }
    static String string(Object o) { if(!(o instanceof String))fail("문자열이 필요합니다");return (String)o; }
    @SuppressWarnings("unchecked") static Map<String,Object> object(Object o) { if(!(o instanceof Map))fail("객체가 필요합니다");return (Map<String,Object>)o; }
    @SuppressWarnings("unchecked") static List<Object> array(Object o) { if(!(o instanceof List))fail("배열이 필요합니다");return (List<Object>)o; }
    static void fields(Map<String,Object> map,String...allowed) { Set<String> set=new HashSet<>(Arrays.asList(allowed));for(String s:map.keySet())if(!set.contains(s))fail("잠금 파일에 알 수 없는 필드가 있습니다: "+s); }
    static final class Json {
        final String s;int i,depth;Json(String s){this.s=s;}
        Object parse(){Object v=value();ws();if(i!=s.length())fail("JSON 뒤에 불필요한 내용이 있습니다");return v;}
        void ws(){while(i<s.length()&&" \r\n\t".indexOf(s.charAt(i))>=0)i++;}
        char take(){if(i>=s.length())fail("JSON이 중간에 끊겼습니다");return s.charAt(i++);}
        Object value(){if(++depth>64)fail("JSON 중첩 깊이 제한을 넘었습니다");try{return innerValue();}finally{depth--;}}
        Object innerValue(){ws();char c=take();if(c=='"')return text();if(c=='{'){Map<String,Object> m=new LinkedHashMap<>();ws();if(i<s.length()&&s.charAt(i)=='}'){i++;return m;}for(;;){ws();if(take()!='"')fail("JSON 키가 올바르지 않습니다");String k=text();ws();if(take()!=':')fail("JSON 콜론이 필요합니다");if(m.containsKey(k))fail("JSON 키가 중복됩니다: "+k);m.put(k,value());ws();char n=take();if(n=='}')return m;if(n!=',')fail("JSON 객체 구분자가 올바르지 않습니다");}}
            if(c=='['){List<Object> a=new ArrayList<>();ws();if(i<s.length()&&s.charAt(i)==']'){i++;return a;}for(;;){a.add(value());ws();char n=take();if(n==']')return a;if(n!=',')fail("JSON 배열 구분자가 올바르지 않습니다");}}
            if(c>='0'&&c<='9'){int start=i-1;while(i<s.length()&&Character.isDigit(s.charAt(i)))i++;return Long.valueOf(s.substring(start,i));}fail("지원하지 않는 JSON 값입니다");return null;}
        String text(){StringBuilder b=new StringBuilder();for(;;){char c=take();if(c=='"')return b.toString();if(c<32)fail("JSON에 허용하지 않는 제어 문자가 있습니다");if(c!='\\'){b.append(c);continue;}c=take();switch(c){case '"':case '\\':case '/':b.append(c);break;case 'n':b.append('\n');break;case 'r':b.append('\r');break;case 't':b.append('\t');break;case 'b':b.append('\b');break;case 'f':b.append('\f');break;case 'u':if(i+4>s.length())fail("JSON 이스케이프가 올바르지 않습니다");try{b.append((char)Integer.parseInt(s.substring(i,i+4),16));}catch(NumberFormatException e){fail("JSON 유니코드 이스케이프가 올바르지 않습니다");}i+=4;break;default:fail("JSON 이스케이프가 올바르지 않습니다");}}}
    }
    static final class Artifact {
        String id,type;Path file,dir;List<String> dependencies=new ArrayList<>();
    }
    final Path work;final String abi;final int machine;final LinkedHashMap<String,Artifact> artifacts=new LinkedHashMap<>();
    final List<Path> javaSources=new ArrayList<>(),jars=new ArrayList<>(),resources=new ArrayList<>();
    final List<Document> manifests=new ArrayList<>();final LinkedHashSet<String> packages=new LinkedHashSet<>();
    final Map<String,String> classes=new HashMap<>();final Map<String,byte[]> payload=new TreeMap<>();
    long expanded;int entries;String minD8="0.0.0";
    AndroidJvmPackager(Path work,String abi){
        if(!abi.equals("arm64-v8a")&&!abi.equals("x86_64"))fail("지원하지 않는 Android ABI: "+abi);
        this.work=work;this.abi=abi;this.machine=abi.equals("x86_64")?62:183;
    }
    void plan(Path plan) throws Exception {
        for(String line:Files.readAllLines(plan,StandardCharsets.UTF_8)){
            String[] p=line.split("\t",-1);if(p.length!=2||!p[0].equals("source"))continue;
            Path source=Paths.get(p[1]).toRealPath();String name=source.getFileName().toString();
            if(name.endsWith(".java"))javaSources.add(source);
            else if(name.endsWith(".android.lock.json"))lock(source);
            else if(name.endsWith(".jar")||name.endsWith(".aar"))fail("JAR/AAR을 체크섬 잠금 파일에 선언하세요: "+source);
        }
        for(Artifact a:artifacts.values())for(String d:a.dependencies)if(!artifacts.containsKey(d))fail("잠금 파일에 없는 의존성: "+d+" / 필요: "+a.id);
        List<Artifact> order=new ArrayList<>();Set<String> done=new HashSet<>();for(Artifact a:artifacts.values())visit(a,new HashSet<>(),done,order);
        int index=0;for(Artifact a:order){a.dir=work.resolve("archives/"+(index++));if(a.type.equals("aar"))aar(a);else if(a.type.equals("jar")){jars.add(a.file);inspectJar(a.file,a.id);}}
    }
    void lock(Path file) throws Exception {
        if(Files.size(file)>4L<<20)fail("잠금 파일이 너무 큽니다");Map<String,Object> root=object(new Json(read(file)).parse());fields(root,"version","roots","artifacts","minD8Version");if(!Long.valueOf(1).equals(root.get("version")))fail("지원하지 않는 잠금 파일 버전입니다");
        if(root.containsKey("minD8Version")){String v=string(root.get("minD8Version"));if(!v.matches("[0-9]+\\.[0-9]+\\.[0-9]+"))fail("minD8Version이 올바르지 않습니다");if(compareVersion(v,minD8)>0)minD8=v;}
        Set<String> inLock=new HashSet<>();for(Object value:array(root.get("artifacts"))){Map<String,Object> row=object(value);fields(row,"id","path","type","sha256","dependencies","url");Artifact a=new Artifact();a.id=string(row.get("id"));if(!a.id.matches("[A-Za-z0-9_.-]+:[A-Za-z0-9_.-]+:[A-Za-z0-9_.-]+"))fail("의존성 좌표에 정확한 버전을 지정하세요: "+a.id);a.type=string(row.get("type"));if(!a.type.equals("jar")&&!a.type.equals("aar")&&!a.type.equals("pom"))fail("지원하지 않는 압축 파일 형식: "+a.type);
            String relative=string(row.get("path"));safeName(relative);a.file=file.getParent().resolve(relative).toRealPath();if(!a.file.startsWith(file.getParent().toRealPath()))fail("잠금 파일의 경로가 해당 폴더를 벗어납니다");if(Files.size(a.file)>MAX_ARCHIVE)fail("압축 파일이 너무 큽니다: "+a.id);
            String checksum=string(row.get("sha256"));if(!checksum.matches("[0-9a-f]{64}")||!sha(a.file).equals(checksum))fail("체크섬이 맞지 않습니다: "+a.id);
            for(Object d:array(row.get("dependencies")))a.dependencies.add(string(d));if(!inLock.add(a.id))fail("의존성 좌표가 중복됩니다: "+a.id);
            for(Artifact existing:artifacts.values())if(!existing.id.equals(a.id)&&existing.id.substring(0,existing.id.lastIndexOf(':')).equals(a.id.substring(0,a.id.lastIndexOf(':'))))fail("잠금 파일에 여러 버전이 있습니다: "+a.id);
            Artifact old=artifacts.get(a.id);if(old!=null){if(!sha(old.file).equals(checksum)||!old.type.equals(a.type)||!old.dependencies.equals(a.dependencies))fail("의존성 좌표가 충돌합니다: "+a.id);}else artifacts.put(a.id,a);
        }
        if(array(root.get("roots")).isEmpty())fail("잠금 파일에 루트가 없습니다");
        for(Object r:array(root.get("roots")))if(!inLock.contains(string(r)))fail("잠금 파일에 루트 항목이 없습니다: "+r);
        // The final graph is closed and all inputs are explicit; no URLs are opened.
    }
    void visit(Artifact a,Set<String> path,Set<String> done,List<Artifact> order){if(done.contains(a.id))return;if(!path.add(a.id))fail("의존성이 순환합니다: "+a.id);for(String d:a.dependencies)visit(artifacts.get(d),path,done,order);path.remove(a.id);done.add(a.id);order.add(a);}
    static void safeName(String s){for(int i=0;i<s.length();i++)if(s.charAt(i)<32)fail("경로에 제어 문자가 있습니다");if(s.isEmpty()||s.startsWith("/")||s.indexOf('\\')>=0||s.indexOf('\0')>=0||s.indexOf(':')>=0)fail("안전하지 않은 압축 파일·경로 이름입니다: "+s);String[] parts=s.split("/",-1);for(int i=0;i<parts.length;i++)if(parts[i].equals("..")||parts[i].equals(".")||(parts[i].isEmpty()&&i<parts.length-1))fail("경로에 상위 이동 또는 빈 부분이 있습니다: "+s);}
    byte[] entry(ZipFile zip,ZipEntry e) throws Exception {if(++entries>MAX_ENTRIES)fail("ZIP 항목 수 제한을 넘었습니다");if(e.getSize()>MAX_ARCHIVE)fail("ZIP 항목이 너무 큽니다: "+e.getName());try(InputStream in=zip.getInputStream(e);ByteArrayOutputStream out=new ByteArrayOutputStream()){byte[] b=new byte[65536];int n;while((n=in.read(b))>=0){expanded+=n;if(expanded>MAX_EXPANDED||out.size()+n>MAX_ARCHIVE)fail("압축 해제 크기 제한을 넘었습니다");out.write(b,0,n);}byte[] bytes=out.toByteArray();CRC32 crc=new CRC32();crc.update(bytes);if(e.getCrc()>=0&&crc.getValue()!=e.getCrc())fail("ZIP CRC가 맞지 않습니다: "+e.getName());return bytes;}}
    void put(String name,byte[] bytes) throws IOException {safeName(name);byte[] old=payload.get(name);if(old==null){payload.put(name,bytes);return;}if(Arrays.equals(old,bytes))return;if((name.startsWith("META-INF/com.android.tools/proguard/")||name.startsWith("META-INF/proguard/"))){byte[] joined=(new String(old,StandardCharsets.UTF_8)+"\n"+new String(bytes,StandardCharsets.UTF_8)).getBytes(StandardCharsets.UTF_8);payload.put(name,joined);return;}if(name.startsWith("META-INF/services/")){LinkedHashSet<String> lines=new LinkedHashSet<>();for(byte[] v:new byte[][]{old,bytes})for(String s:new String(v,StandardCharsets.UTF_8).split("\n"))if(!s.trim().isEmpty())lines.add(s.trim());payload.put(name,(String.join("\n",lines)+"\n").getBytes(StandardCharsets.UTF_8));return;}fail("패키지 자원이 충돌합니다: "+name);}
    void inspectJar(Path jar,String owner) throws Exception {Set<String> names=new HashSet<>();try(ZipFile zip=new ZipFile(jar.toFile())){Enumeration<? extends ZipEntry> es=zip.entries();while(es.hasMoreElements()){ZipEntry e=es.nextElement();String name=e.getName();safeName(name);if(!names.add(name))fail("ZIP 항목이 중복됩니다: "+name+" / 파일: "+owner);if(e.isDirectory()){if(++entries>MAX_ENTRIES)fail("ZIP 항목 수 제한을 넘었습니다");continue;}
            if(name.endsWith(".class")){entry(zip,e);if(name.equals("module-info.class")||name.startsWith("META-INF/versions/"))continue;String previous=classes.putIfAbsent(name,owner);if(previous!=null)fail("클래스가 중복됩니다: "+name+" / 출처: "+previous+" 및 "+owner);}
            else if(name.matches("(?i)META-INF/(LICENSE|NOTICE|COPYING).*"))put("META-INF/hmje-notices/"+owner.replace(':','_')+"/"+name.substring(9),entry(zip,e));
            else if(!name.equals("META-INF/MANIFEST.MF")&&!name.matches("META-INF/[^/]+\\.(SF|RSA|DSA|EC)")&&!name.startsWith("META-INF/versions/"))put(name,entry(zip,e));
        }}}
    void aar(Artifact a) throws Exception {String prefix="jni/"+abi+"/";Set<String> names=new HashSet<>(),portableNames=new HashSet<>(),nativeNames=new HashSet<>(),selectedNames=new HashSet<>();try(ZipFile zip=new ZipFile(a.file.toFile())){Enumeration<? extends ZipEntry> es=zip.entries();while(es.hasMoreElements()){ZipEntry e=es.nextElement();String name=e.getName();safeName(name);if(!names.add(name))fail("ZIP 항목이 중복됩니다: "+name+" / 파일: "+a.id);if(!portableNames.add(java.text.Normalizer.normalize(name,java.text.Normalizer.Form.NFC).toLowerCase(Locale.ROOT)))fail("운영체제 간에 이름이 충돌하는 ZIP 항목입니다: "+name+" / 파일: "+a.id);if(e.isDirectory()){if(++entries>MAX_ENTRIES)fail("ZIP 항목 수 제한을 넘었습니다");continue;}byte[] b=entry(zip,e);
            if(name.startsWith("jni/")&&name.endsWith(".so"))nativeNames.add(name.substring(name.lastIndexOf('/')+1));
            if(name.equals("AndroidManifest.xml")||name.equals("classes.jar")||name.startsWith("libs/")&&name.endsWith(".jar")||name.startsWith("res/")||name.equals("META-INF/com/android/build/gradle/aar-metadata.properties")){Path p=a.dir.resolve(name);Files.createDirectories(p.getParent());Files.write(p,b);}
            else if(name.startsWith("assets/"))put(name,b);
            else if(name.startsWith(prefix)&&name.endsWith(".so")){if(b.length<20||b[0]!=127||b[1]!='E'||b[2]!='L'||b[3]!='F'||b[4]!=2||b[5]!=1||(b[18]&255)!=machine||b[19]!=0)fail("올바르지 않은 "+abi+" 네이티브 라이브러리: "+name);selectedNames.add(name.substring(name.lastIndexOf('/')+1));put("lib/"+abi+"/"+name.substring(prefix.length()),b);}
            else if(name.startsWith("prefab/"))fail("AAR prefab에 네이티브 링크를 명시하세요: "+a.id);
            else if(name.equals("proguard.txt")||name.equals("consumer-rules.pro"))put("META-INF/hmje-consumer-rules/"+a.id.replace(':','_')+"-"+name,b);
            else if(name.equals("baseline-prof.txt"))put("META-INF/hmje-consumer-profiles/"+a.id.replace(':','_')+".txt",b);
            else if(name.startsWith("third_party_licenses.")||name.matches("(?i).*[/]?(LICENSE|NOTICE|COPYING)[^/]*"))put("META-INF/hmje-notices/"+a.id.replace(':','_')+"/"+name,b);
        }}
        if(!selectedNames.containsAll(nativeNames))fail("AAR 네이티브 라이브러리에 없는 ABI: "+abi+" / 의존성: "+a.id);
        Path manifest=a.dir.resolve("AndroidManifest.xml");if(!Files.exists(manifest))fail("AAR 매니페스트가 없습니다: "+a.id);Document xml=xml(manifest);manifests.add(xml);String pkg=xml.getDocumentElement().getAttribute("package");if(!pkg.matches("[A-Za-z_]\\w*(\\.[A-Za-z_]\\w*)+"))fail("AAR 패키지 이름이 올바르지 않습니다: "+a.id);packages.add(pkg);
        Path res=a.dir.resolve("res");if(Files.isDirectory(res))resources.add(res);
        List<Path> found=new ArrayList<>();try(java.util.stream.Stream<Path> stream=Files.walk(a.dir)){stream.filter(p->p.toString().endsWith(".jar")).forEach(found::add);}Collections.sort(found);for(Path jar:found){jars.add(jar);inspectJar(jar,a.id);}
    }
    static Document xml(Path p) throws Exception {DocumentBuilderFactory f=DocumentBuilderFactory.newInstance();f.setNamespaceAware(true);f.setFeature("http://apache.org/xml/features/disallow-doctype-decl",true);f.setFeature("http://xml.org/sax/features/external-general-entities",false);f.setFeature("http://xml.org/sax/features/external-parameter-entities",false);f.setAttribute(XMLConstants.ACCESS_EXTERNAL_DTD,"");f.setAttribute(XMLConstants.ACCESS_EXTERNAL_SCHEMA,"");return f.newDocumentBuilder().parse(p.toFile());}
    static void xmlWrite(Document xml,Path p) throws Exception {TransformerFactory f=TransformerFactory.newInstance();f.setAttribute(XMLConstants.ACCESS_EXTERNAL_DTD,"");f.setAttribute(XMLConstants.ACCESS_EXTERNAL_STYLESHEET,"");Transformer t=f.newTransformer();t.setOutputProperty(OutputKeys.INDENT,"yes");t.transform(new DOMSource(xml),new StreamResult(p.toFile()));}
    static List<Element> children(Element parent){List<Element> out=new ArrayList<>();for(Node n=parent.getFirstChild();n!=null;n=n.getNextSibling())if(n instanceof Element)out.add((Element)n);return out;}
    static Element child(Element p,String name){for(Element e:children(p))if(e.getTagName().equals(name))return e;return null;}
    static String attr(Element e,String name){return e.getAttributeNS(ANDROID,name);}
    static int number(String s,String label){try{return Integer.parseInt(s);}catch(NumberFormatException e){fail("숫자가 필요합니다: "+label+": "+s);return 0;}}
    static String component(String value,String pkg){if(value.isEmpty())return value;if(value.startsWith("."))return pkg+value;if(value.indexOf('.')<0)return pkg+"."+value;return value;}
    static boolean componentTag(String tag){return Arrays.asList("activity","activity-alias","service","receiver","provider","application","instrumentation").contains(tag);}
    static void normalize(Element e,String pkg,String appId){
        NamedNodeMap attributes=e.getAttributes();List<Attr> remove=new ArrayList<>();
        for(int i=0;i<attributes.getLength();i++){
            Attr a=(Attr)attributes.item(i);String value=a.getValue();
            if(TOOLS.equals(a.getNamespaceURI())){
                if(!a.getLocalName().equals("ignore")&&!(a.getLocalName().equals("node")&&value.equals("merge")))fail("지원하지 않는 매니페스트 지시자 tools:"+a.getLocalName()+"="+value);
                remove.add(a);continue;
            }
            value=value.replace("${applicationId}",appId);
            if(value.contains("${"))fail("매니페스트 치환값을 찾지 못했습니다: "+value);
            if(ANDROID.equals(a.getNamespaceURI())&&((a.getLocalName().equals("name")&&componentTag(e.getTagName()))||a.getLocalName().equals("targetActivity")||a.getLocalName().equals("parentActivityName")||a.getLocalName().equals("appComponentFactory")))value=component(value,pkg);
            a.setValue(value);
        }
        for(Attr a:remove)e.removeAttributeNode(a);
        for(Element c:children(e))normalize(c,pkg,appId);
    }
    static String signature(Element e){
        List<String> a=new ArrayList<>();NamedNodeMap attrs=e.getAttributes();
        for(int i=0;i<attrs.getLength();i++){Node n=attrs.item(i);if(!n.getNodeName().startsWith("xmlns"))a.add(n.getNamespaceURI()+":"+n.getLocalName()+"="+n.getNodeValue());}
        Collections.sort(a);List<String> c=new ArrayList<>();for(Element n:children(e))c.add(signature(n));Collections.sort(c);
        return e.getTagName()+a+c;
    }
    static String identity(Element e){
        String tag=e.getTagName();
        if(tag.equals("application")||tag.equals("queries")||tag.equals("supports-screens"))return tag;
        String name=attr(e,"name");if(!name.isEmpty()&&!tag.equals("intent-filter"))return tag+":"+name;
        return signature(e);
    }
    static void merge(Element target,Element source,Set<String> appOverrides,String path){
        NamedNodeMap attrs=source.getAttributes();
        for(int i=0;i<attrs.getLength();i++){
            Attr a=(Attr)attrs.item(i);if(a.getName().startsWith("xmlns")||a.getName().equals("package"))continue;
            String ns=a.getNamespaceURI(),local=a.getLocalName();if(local==null)local=a.getName();
            Attr old=target.getAttributeNodeNS(ns,local);String key=path+"/@"+ns+":"+local;
            if(old==null)target.setAttributeNS(ns,a.getName(),a.getValue());
            else if(!old.getValue().equals(a.getValue())&&!appOverrides.contains(key))fail("매니페스트 속성이 충돌합니다: "+key+": "+old.getValue()+" / "+a.getValue());
        }
        for(Element next:children(source)){
            String id=identity(next);Element matching=null;
            for(Element existing:children(target))if(identity(existing).equals(id)){matching=existing;break;}
            if(matching==null)target.appendChild(target.getOwnerDocument().importNode(next,true));
            else merge(matching,next,appOverrides,path+"/"+id);
        }
    }
    static void overrides(Element e,String path,Set<String> set){
        NamedNodeMap attrs=e.getAttributes();for(int i=0;i<attrs.getLength();i++){Attr a=(Attr)attrs.item(i);set.add(path+"/@"+a.getNamespaceURI()+":"+(a.getLocalName()==null?a.getName():a.getLocalName()));}
        for(Element c:children(e))overrides(c,path+"/"+identity(c),set);
    }
    Path manifest(Path source,int minSdk,int targetSdk,int compileSdk) throws Exception {
        Document out=xml(source);Element appRoot=out.getDocumentElement();String appId=appRoot.getAttribute("package");
        if(!appRoot.getTagName().equals("manifest")||!appId.matches("[A-Za-z_]\\w*(\\.[A-Za-z_]\\w*)+"))fail("앱 매니페스트의 패키지 이름이 올바르지 않습니다");
        normalize(appRoot,appId,appId);Set<String> appOverrides=new HashSet<>();overrides(appRoot,"manifest",appOverrides);
        for(Document d:manifests){
            Element root=d.getDocumentElement();normalize(root,root.getAttribute("package"),appId);
            Element sdk=child(root,"uses-sdk");if(sdk!=null){String v=attr(sdk,"minSdkVersion");if(!v.isEmpty()&&number(v,"library minSdk")>minSdk)fail("라이브러리 minSdk "+v+" 값이 앱의 minSdk보다 큽니다: "+minSdk);root.removeChild(sdk);}
            // Library version/compile SDK metadata never replace the app's identity.
            for(String s:new String[]{"versionCode","versionName","compileSdkVersion","compileSdkVersionCodename"})root.removeAttributeNS(ANDROID,s);
            root.removeAttribute("platformBuildVersionCode");root.removeAttribute("platformBuildVersionName");
            merge(appRoot,root,appOverrides,"manifest");
        }
        Element sdk=child(appRoot,"uses-sdk");if(sdk==null){sdk=out.createElement("uses-sdk");appRoot.insertBefore(sdk,appRoot.getFirstChild());}
        sdk.setAttributeNS(ANDROID,"android:minSdkVersion",Integer.toString(minSdk));sdk.setAttributeNS(ANDROID,"android:targetSdkVersion",Integer.toString(targetSdk));
        Element application=child(appRoot,"application");if(application==null)fail("매니페스트에 application 항목이 없습니다");
        for(Element c:children(application))if(targetSdk>=31&&Arrays.asList("activity","activity-alias","service","receiver").contains(c.getTagName())&&child(c,"intent-filter")!=null&&!attr(c,"exported").matches("true|false"))fail("intent-filter가 있는 구성 요소에 android:exported를 명시하세요: "+attr(c,"name"));
        for(Artifact a:artifacts.values())if(a.type.equals("aar")){
            Path p=a.dir.resolve("META-INF/com/android/build/gradle/aar-metadata.properties");if(!Files.exists(p))continue;
            Properties m=new Properties();try(Reader r=Files.newBufferedReader(p)){m.load(r);}
            for(String f:new String[]{"aarFormatVersion","aarMetadataVersion"})if(!m.getProperty(f,"1.0").equals("1.0"))fail("지원하지 않는 "+f+" "+a.id);
            if(number(m.getProperty("minCompileSdk","1"),"minCompileSdk")>compileSdk)fail("minCompileSdk가 플랫폼 android.jar 버전보다 큽니다: "+a.id);
            if(number(m.getProperty("minCompileSdkExtension","0"),"minCompileSdkExtension")>0)fail("SDK 확장을 지원하는 플랫폼을 명시하세요: "+a.id);
            if(Boolean.parseBoolean(m.getProperty("coreLibraryDesugaringEnabled","false")))fail("코어 라이브러리 디슈가링이 선언되지 않았습니다: "+a.id);
        }
        Path p=work.resolve("AndroidManifest.xml");xmlWrite(out,p);return p;
    }
    static List<String> sdkCommand(List<String> command) {
        String tool=command.get(0);
        if(System.getProperty("os.name").startsWith("Windows") && tool.equals("javac")) {
            List<String> result=new ArrayList<>(command);
            result.set(0,Paths.get(System.getProperty("java.home"),"bin","javac.exe").toString());return result;
        }
        if(System.getProperty("os.name").startsWith("Windows") && tool.toLowerCase(Locale.ROOT).endsWith("d8.bat")) {
            Path jar=Paths.get(tool).toAbsolutePath().getParent().resolve("lib/d8.jar");
            List<String> result=new ArrayList<>(Arrays.asList(Paths.get(System.getProperty("java.home"),"bin","java.exe").toString(),"-cp",jar.toString(),"com.android.tools.r8.D8"));
            result.addAll(command.subList(1,command.size()));return result;
        }
        return command;
    }
    static void run(List<String> command) throws Exception {
        Process p=new ProcessBuilder(sdkCommand(command)).inheritIO().start();int status=p.waitFor();if(status!=0)fail("SDK 도구 실행 실패 (종료 코드 "+status+"): "+command.get(0));
    }
    static int compareVersion(String a,String b){String[] aa=a.split("\\."),bb=b.split("\\.");for(int i=0;i<3;i++){int c=Integer.compare(number(aa[i],"tool version"),number(bb[i],"tool version"));if(c!=0)return c;}return 0;}
    void checkD8(String d8) throws Exception {
        if(minD8.equals("0.0.0"))return;
        Process p=new ProcessBuilder(sdkCommand(Arrays.asList(d8,"--version"))).redirectErrorStream(true).start();ByteArrayOutputStream out=new ByteArrayOutputStream();byte[] b=new byte[1024];int n;try(InputStream in=p.getInputStream()){while((n=in.read(b))>=0){if(out.size()+n>65536)fail("D8 버전 응답이 너무 큽니다");out.write(b,0,n);}}
        String v=new String(out.toByteArray(),StandardCharsets.UTF_8);java.util.regex.Matcher m=java.util.regex.Pattern.compile("D8 ([0-9]+\\.[0-9]+\\.[0-9]+)([^0-9]|$)").matcher(v);
        if(p.waitFor()!=0||!m.find()||compareVersion(m.group(1),minD8)<0)fail("D8 최소 버전: "+minD8+" 이상이 필요합니다. HMJE_ANDROID_D8_OVERRIDE로 호환되는 SDK 도구를 지정하세요");
    }
    static List<Path> files(Path dir,String suffix) throws IOException {
        List<Path> result=new ArrayList<>();if(Files.exists(dir))try(java.util.stream.Stream<Path> s=Files.walk(dir)){s.filter(p->Files.isRegularFile(p)&&p.toString().endsWith(suffix)).forEach(result::add);}Collections.sort(result);return result;
    }
    static void archive(Path destination,Map<String,byte[]> entries) throws IOException {
        try(ZipOutputStream out=new ZipOutputStream(Files.newOutputStream(destination))){for(Map.Entry<String,byte[]> e:entries.entrySet()){ZipEntry z=new ZipEntry(e.getKey());z.setTime(0);if(e.getKey().equals("resources.arsc")){CRC32 crc=new CRC32();crc.update(e.getValue());z.setMethod(ZipEntry.STORED);z.setSize(e.getValue().length);z.setCompressedSize(e.getValue().length);z.setCrc(crc.getValue());}out.putNextEntry(z);out.write(e.getValue());out.closeEntry();}}
    }
    // Android 36.1 is a minor platform release; minCompileSdk compares the major API.
    static int platformApi(Path platform) {
        String name=platform.getParent().getFileName().toString();
        if(!name.matches("android-[0-9]+(\\.[0-9]+)?"))fail("올바르지 않은 platform API: "+name);
        String[] version=name.substring(8).split("\\.");
        int major=number(version[0],"platform API");
        if(version.length==2)number(version[1],"platform minor API");
        return major;
    }
    void build(Path plan,Path manifest,Path platform,String aapt2,String d8,int minSdk,int targetSdk,List<Path> appJava) throws Exception {
        int compileSdk=platformApi(platform);
        plan(plan);checkD8(d8);Path merged=manifest(manifest,minSdk,targetSdk,compileSdk),generated=work.resolve("generated"),classesDir=work.resolve("classes"),dex=work.getParent().resolve("dex");
        // The coordinator's own res/ (next to the manifest) carries app resources such as
        // the FileProvider path list; link it with the dependency resources so manifest
        // references like @xml/hmje_file_paths resolve.
        Path appRes=manifest.toAbsolutePath().getParent().resolve("res");
        if(Files.isDirectory(appRes)){try(java.util.stream.Stream<Path> walk=Files.walk(appRes)){if(walk.anyMatch(Files::isRegularFile))resources.add(appRes);}}
        Files.createDirectories(generated);Files.createDirectories(classesDir);Files.createDirectories(dex);
        List<String> link=new ArrayList<>(Arrays.asList(aapt2,"link","-o",work.resolve("resources.apk").toString(),"-I",platform.toString(),"--manifest",merged.toString(),"--java",generated.toString(),"--auto-add-overlay","--non-final-ids"));
        if(!packages.isEmpty()){link.add("--extra-packages");link.add(String.join(":",packages));}
        int index=0;for(Path res:resources){Path compiled=work.resolve("res-"+(index++)+".zip");run(Arrays.asList(aapt2,"compile","--dir",res.toString(),"-o",compiled.toString()));link.add("-R");link.add(compiled.toString());}
        run(link);
        List<String> classpath=new ArrayList<>();classpath.add(platform.toString());for(Path jar:jars)classpath.add(jar.toString());
        Path lambdaStubs=Paths.get(aapt2).toAbsolutePath().getParent().resolve("core-lambda-stubs.jar");
        if(!Files.isRegularFile(lambdaStubs))fail("aapt2 옆에 SDK core-lambda-stubs.jar이 없습니다");
        String bootclasspath=platform+File.pathSeparator+lambdaStubs;
        List<String> javac=new ArrayList<>(Arrays.asList("javac","-source","8","-target","8","-proc:none","-encoding","UTF-8","-bootclasspath",bootclasspath,"-classpath",String.join(File.pathSeparator,classpath),"-d",classesDir.toString()));
        for(Path java:appJava)javac.add(java.toString());for(Path java:javaSources)javac.add(java.toString());for(Path java:files(generated,".java"))javac.add(java.toString());run(javac);
        Map<String,byte[]> compiledClasses=new TreeMap<>();for(Path f:files(classesDir,".class")){String name=classesDir.relativize(f).toString().replace(File.separatorChar,'/');if(classes.containsKey(name))fail("앱 클래스가 중복됩니다: "+name+" / 의존성: "+classes.get(name));compiledClasses.put(name,Files.readAllBytes(f));}
        Path appJar=work.resolve("application.jar");archive(appJar,compiledClasses);
        List<String> dexCommand=new ArrayList<>(Arrays.asList(d8,"--output",dex.toString(),"--min-api",Integer.toString(minSdk),"--lib",platform.toString(),appJar.toString()));for(Path jar:jars)dexCommand.add(jar.toString());run(dexCommand);
        // App assets are copied later by the coordinator. Never let zip update hide a library conflict.
        for(String line:Files.readAllLines(plan,StandardCharsets.UTF_8)){String[] p=line.split("\t",-1);if(p.length==3&&p[0].equals("resource")){String name="assets/"+p[2];safeName(name);byte[] old=payload.get(name);if(old!=null&&!Arrays.equals(old,Files.readAllBytes(Paths.get(p[1]))))fail("앱 자산이 의존성 자산과 충돌합니다: "+name);}}
        if(payload.containsKey("lib/"+abi+"/libhmjeapp.so"))fail("의존성이 앱 전용 네이티브 라이브러리 libhmjeapp.so를 포함합니다");
        try(ZipFile zip=new ZipFile(work.resolve("resources.apk").toFile())){Enumeration<? extends ZipEntry> es=zip.entries();while(es.hasMoreElements()){ZipEntry e=es.nextElement();if(!e.isDirectory())put(e.getName(),entry(zip,e));}}
        for(Path f:files(dex,".dex"))put(f.getFileName().toString(),Files.readAllBytes(f));
        archive(work.getParent().resolve("unsigned-base.apk"),payload);
        write(work.resolve("inputs.sha256"),receipt());
        System.out.println("Android JVM: "+artifacts.size()+" locked artifacts, "+javaSources.size()+" declared Java sources, "+classes.size()+" dependency classes");
    }
    String receipt() throws Exception {StringBuilder out=new StringBuilder();for(Artifact a:artifacts.values())out.append(sha(a.file)).append("  ").append(a.id).append('\n');for(Path p:javaSources)out.append(sha(p)).append("  ").append(p).append('\n');return out.toString();}
    public static void main(String[] args) throws Exception {
        try{
            String abi="arm64-v8a";
            if(args.length>0&&args[0].equals("--abi")){
                if(args.length<2)fail("Android ABI를 지정하세요");
                abi=args[1];args=Arrays.copyOfRange(args,2,args.length);
            }
            if(args.length<3)fail("사용법: [--abi arm64-v8a|x86_64] --build plan work manifest android.jar aapt2 d8 minSdk targetSdk app.java... | --validate plan work manifest compileSdk minSdk targetSdk");
            Path plan=Paths.get(args[1]),work=Paths.get(args[2]);Files.createDirectories(work);try(DirectoryStream<Path> present=Files.newDirectoryStream(work)){if(present.iterator().hasNext())fail("패키저 작업 폴더가 비어 있어야 합니다");}AndroidJvmPackager pack=new AndroidJvmPackager(work,abi);
            if(args[0].equals("--validate")&&args.length==7){pack.plan(plan);pack.manifest(Paths.get(args[3]),number(args[5],"minSdk"),number(args[6],"targetSdk"),number(args[4],"compileSdk"));System.out.println("Android JVM validated: "+pack.artifacts.size());return;}
            if(!args[0].equals("--build")||args.length<10)fail("패키저 인자가 올바르지 않습니다");
            List<Path> java=new ArrayList<>();for(int i=9;i<args.length;i++)java.add(Paths.get(args[i]));
            pack.build(plan,Paths.get(args[3]),Paths.get(args[4]),args[5],args[6],number(args[7],"minSdk"),number(args[8],"targetSdk"),java);
        }catch(IllegalArgumentException e){System.err.println(e.getMessage());System.exit(2);}
    }
}
