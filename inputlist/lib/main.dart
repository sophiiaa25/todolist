import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lista de Tarefas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink, // Tema rosa
        useMaterial3: true,
      ),
      home: const TodoListPage(),
    );
  }
}

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  // Controller para capturar o texto do campo
  final TextEditingController _tarefaController = TextEditingController();

  // Lista de tarefas
  List<String> _tarefas = [];

  // Cor de fundo da tela (inicia com rosa claro)
  Color _corFundo = Colors.pink[50]!;

  // Cores disponíveis para alternar (todas válidas no Flutter)
  final List<Color> _cores = [
    Colors.pink[50]!,
    Colors.pink[100]!,
    Colors.pink[200]!,
    Colors.pink[300]!,
    Colors.deepPurple[50]!,
    Colors.purple[50]!,
    Colors.red[50]!,
  ];

  int _indiceCor = 0;

  @override
  void dispose() {
    // Limpa o controller para evitar vazamento de memória
    _tarefaController.dispose();
    super.dispose();
  }

  // Função para adicionar tarefa
  void _adicionarTarefa() {
    String texto = _tarefaController.text.trim();

    // Valida se o campo está vazio
    if (texto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Digite uma tarefa antes de adicionar!'),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      _tarefas.add(texto);
      _tarefaController.clear(); // Limpa o campo após adicionar
    });
  }

  // Função para remover tarefa
  void _removerTarefa(int index) {
    setState(() {
      _tarefas.removeAt(index);
    });

    // Mostra mensagem de confirmação
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tarefa removida com sucesso!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // Função para alterar a cor de fundo
  void _alterarCorFundo() {
    setState(() {
      _indiceCor = (_indiceCor + 1) % _cores.length;
      _corFundo = _cores[_indiceCor];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _corFundo, // Cor de fundo dinâmica
      appBar: AppBar(
        title: const Text(
          ' Minhas Tarefas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pink[400],
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        actions: [
          // Botão para mudar cor na AppBar
          IconButton(
            icon: const Icon(Icons.palette),
            tooltip: 'Mudar cor de fundo',
            onPressed: _alterarCorFundo,
          ),
        ],
      ),
      body: Column(
        children: [
          // Área de entrada de dados
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.pink.shade100,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                // TextField expandido
                Expanded(
                  child: TextField(
                    controller: _tarefaController,
                    decoration: InputDecoration(
                      hintText: 'Digite uma nova tarefa...',
                      hintStyle: TextStyle(color: Colors.pink.shade200),
                      labelText: 'Nova Tarefa',
                      labelStyle: TextStyle(color: Colors.pink.shade400),
                      border: InputBorder.none,
                      icon: Icon(Icons.edit_note, color: Colors.pink.shade400),
                    ),
                    onSubmitted: (_) => _adicionarTarefa(), // Adiciona ao teclar Enter
                  ),
                ),
                const SizedBox(width: 8),
                // Botão de adicionar
                ElevatedButton(
                  onPressed: _adicionarTarefa,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[400],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, size: 20),
                      SizedBox(width: 4),
                      Text('Adicionar'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Botão para mudar cor de fundo
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ElevatedButton.icon(
              onPressed: _alterarCorFundo,
              icon: const Icon(Icons.color_lens),
              label: const Text('Trocar Cor de Fundo'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink[200],
                foregroundColor: Colors.pink[800],
                minimumSize: const Size(double.infinity, 45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
          
          // TEXTO INFORMATIVO SOBRE EDIÇÃO
          const SizedBox(height: 12),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.pink[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.info_outline, size: 16, color: Colors.pink[700]),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '🌸 Clique em qualquer tarefa para EDITAR 🌸',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.pink[800],
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Título da lista
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.list_alt, color: Colors.pink[600], size: 24),
                const SizedBox(width: 8),
                Text(
                  'Suas Tarefas',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink[800],
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.pink[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_tarefas.length} itens',
                    style: TextStyle(color: Colors.pink[700], fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Lista de tarefas
          Expanded(
            child: _tarefas.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.checklist, size: 80, color: Colors.pink[200]),
                        const SizedBox(height: 16),
                        Text(
                          'Nenhuma tarefa ainda!',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.pink[300],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Adicione suas tarefas acima ✨',
                          style: TextStyle(color: Colors.pink[200]),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _tarefas.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.pink[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.pink[700],
                              ),
                            ),
                          ),
                          title: Text(
                            _tarefas[index],
                            style: const TextStyle(fontSize: 16),
                          ),
                          subtitle: Text(
                            'Adicionada • ${DateTime.now().day}/${DateTime.now().month}',
                            style: TextStyle(fontSize: 12, color: Colors.pink[300]),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                            tooltip: 'Remover tarefa',
                            onPressed: () => _removerTarefa(index),
                          ),
                          onTap: () {
                            // Ao clicar na tarefa, mostra opção de editar
                            _editarTarefaDialog(index);
                          },
                        ),
                      );
                    },
                  ),
          ),
          
          const SizedBox(height: 8),
        ],
      ),
    );
  }
  
  // Função para editar tarefa
  void _editarTarefaDialog(int index) {
    TextEditingController editController = TextEditingController(text: _tarefas[index]);
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(' Editar Tarefa'),
          content: TextField(
            controller: editController,
            decoration: InputDecoration(
              hintText: 'Digite a nova descrição',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (editController.text.trim().isNotEmpty) {
                  setState(() {
                    _tarefas[index] = editController.text.trim();
                  });
                }
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pink[400]),
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );
  }
}