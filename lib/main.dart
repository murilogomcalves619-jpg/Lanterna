import 'package:flutter/material.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'lanterna inteligente',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD700),
           brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: Color(0xFF0D0D0D),

        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF1A1A1A),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const PermissionWrapper(),
    );
  }
}

class AppCores{
  static const amarelo = Color(0xFFFFD700);
  static const cinzaEscuro = Color(0xFF1A1A1A);
  static const cinzaMedio = Color(0xFF2C2C2C);
  static const cinzaTexto = Color(0xFF888888);
  static const vermelho = Color(0xFFEF5350);
  static const azul = Color(0xFF42A5F5);
  static const verde = Color(0xFF66BB6A);
  static const roxo = Color(0xFFAB47BC);
}

class PermissionWrapper extends StatefulWidget{
  const PermissionWrapper({super.key});
  @override
  State<PermissionWrapper> createState() => _PermissionWraperState();
}

class LanternaScreen extends StatefulWidget{
  const LanternaScreen({super.key});
  @override
  State<LanternaScreen> createState() => _LanternaScreenState();
}

class _PermissionWraperState extends State<PermissionWrapper>
    with WidgetsBindingObserver{
      PermissionStatus _status = PermissionStatus.denied;
      bool _verificando = true;

      @override
      void initState() {
        super.initState();
        WidgetsBinding.instance.addObserver(this);
        _verificar();
      }

      @override
      void dispose() {
        WidgetsBinding.instance.removeObserver(this);
        super.dispose();
      }

      @override
      void didChangeApplifecycleState() {
        void didChangeApplifecycleState(AppLifecycleState state);
        if (state == AppLifecycleState.resumed) _verificar();
      }

      Future<void> _verificar() async{
        setState(() => _verificando = true);
        final s = await Permission.camera.status;
        setState(() {_status = s; _verificando = false; });
      }

      Future<void> _solicitar() async{
        setState(() => _verificando = true);
        final s = await Permission.camera.status;
        setState(() {_status = s; _verificando = false; });
      }
    }

class _LanternaScreenState extends State<LanternaScreen>{
  
  @override
  void initState(){
    super.initState();
  }
@override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color(0xFF0D0D0D),
      //cor de fundo 0D0D0D
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              // padding: simétrico horizontal 20, vertical 16
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // alinhamento mínimo do eixo: spaceBetween
                children: [
                  Text(
                    '🔦 Lanterna',
                    style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  )
                ), 
                 Container(
                  decoration: BoxDecoration(
                    color: AppCores.amarelo,
                    borderRadius: BorderRadius.circular(20),
                  ),
                 ),
                ],
              ),
            ),

            // AQUI VAMOS INSERIR UM CONTAINER JUNTOS

            Container(
              // decoração: roxo se ativo, cinzaEscuro se inativo
              child: Row(
                children: [
                  // Icon: auto_mode
                  // Expanded: título e descrição
                  // Switch: value _modoAutomatico, onChanged _alternarModoAutomatico
                ],
              ),
            ),

            Expanded(
              child: Center(
              child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: Lanternaligada ? 160 : 120,
              height: Lanternaligada ? 160 : 120,

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Lanternaligada
              ? Colors.yellow.withOpacity(0.8)
              : Colors.grey.shade700,

              boxShadow: Lanternaligada
              ? [
                BoxShadow(
                  color: Colors.yellow.withOpacity(0.8),
                  blurRadius: 30,
                  spreadRadius: 10,
                    ),
                    ]
                   : [],
                ),

              child: const Icon(
                Icons.flashlight_on,
                size: 60,
                color: Colors.white,
                ),
              ),
            ),
          ),

            Padding(
              // padding: bottom 60
              child: GestureDetector(
                // AQUI VAMOS INSERIR A AçÃO DEPOIS
                child: AnimatedContainer(
                  // duration: 300ms
                  // width/height: 90, forma: círculo
                  // cor: amarelo se ligada, cinzaMedio se não
                  // Icon: power_settings_new, tamanho 40
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}