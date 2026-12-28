import SwiftUI
import UniformTypeIdentifiers
struct ContentView: View {
 @State var files: [String] = []
 @State var showPicker = false
 @State var msg = "Importe o arquivo do Outlast (APK/OBB/ZIP de até 4GB+)"
 var body: some View {
  ZStack { Color.black.ignoresSafeArea()
   VStack(spacing:16){
    Text("H4YZ1N OUTLAST LAUNCHER").font(.title.bold()).foregroundColor(.red)
    Text(msg).foregroundColor(.gray).multilineTextAlignment(.center)
    Button("IMPORTAR ARQUIVO") { showPicker=true }
     .padding().background(Color.red).foregroundColor(.white).cornerRadius(12)
    List(files, id:\.self) { Text($0).foregroundColor(.green) }.scrollContentBackground(.hidden)
    Button("ATUALIZAR LISTA") { load() }.foregroundColor(.cyan)
   }.padding()
  }.onAppear { load() }
  .fileImporter(isPresented:$showPicker, allowedContentTypes:[.data], allowsMultipleSelection:true) { r in
   if case .success(let urls)=r {
    for u in urls {
     let ok=u.startAccessingSecurityScopedResource()
     let dest=FileManager.default.urls(for:.documentDirectory,in:.userDomainMask)[0].appendingPathComponent(u.lastPathComponent)
     try? FileManager.default.removeItem(at:dest)
     do { try FileManager.default.copyItem(at:u,to:dest); msg="Importado: \(u.lastPathComponent)" }
     catch { msg="Erro: \(error.localizedDescription)" }
     if ok { u.stopAccessingSecurityScopedResource() }
    }; load()
   }
  }
 }
 func load(){
  let dir=FileManager.default.urls(for:.documentDirectory,in:.userDomainMask)[0]
  files=(try? FileManager.default.contentsOfDirectory(atPath:dir.path)) ?? []
 }
}
@main struct AppMain: App { var body: some Scene { WindowGroup { ContentView() } } }
