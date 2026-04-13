import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes_app_422/note_model.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var titleController = TextEditingController();

  var descController = TextEditingController();

  List<NoteModel> listNotes = [];
  List<String> listWeekDays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notes'),
      ),
      body: listNotes.isNotEmpty ? ListView.builder(
        itemCount: listNotes.length,
          itemBuilder: (_, index){
          var time = DateTime.fromMillisecondsSinceEpoch(listNotes[index].createdAt);
          var createdAtDate = time.day;
          var createdAtWeekDay = time.weekday;
          var createdAtTime = '${time.hour}:${time.minute}';

       return Card(
         child: Padding(
           padding: const EdgeInsets.all(8.0),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               ListTile(
                 leading: Container(
                   width: 65,
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(7),
                     color: Colors.pink.withOpacity(0.2)
                   ),
                   child: Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text(listWeekDays[createdAtWeekDay-1]),
                       Text(createdAtDate.toString(),
                         style: TextStyle(
                             fontSize: 19,
                             fontWeight: FontWeight.bold
                         ),)
                     ],

                   ),
                 ),
                 title: Text(listNotes[index].title),
                 subtitle: Text(createdAtTime),
               ),
               Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 12.0),
                 child: Text(listNotes[index].desc),
               )
             ],
           ),
         ),
       );
      }) : Center(
        child: Image.asset('asset/images/OIP.jpg'),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            showModalBottomSheet(
                context: context,
                builder: (_){
                  return Container(
                    height: MediaQuery.of(context).size.height*0.5,
                    padding: EdgeInsets.all(11),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextField(
                          controller: titleController,
                          decoration: InputDecoration(
                            label: Text('Title'),
                            hintText: "Enter title here..",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(11)
                            )
                          ),
                        ),
                        SizedBox(height: 11,),
                        TextField(
                          controller: descController,
                          maxLines: 7,
                          minLines: 4,
                          decoration: InputDecoration(
                              label: Text('Desc'),
                              hintText: "Enter desc here..",
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(11)
                              )
                          ),
                        ),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                          ElevatedButton(
                              onPressed: (){
                                var newNote = NoteModel(
                                    title: titleController.text,
                                    desc: descController.text,
                                    createdAt: DateTime.now().microsecondsSinceEpoch);

                                listNotes.add(newNote);
                                setState(() {

                                });

                                Navigator.pop(context);
                              },
                              child: Text('Add')),
                          ElevatedButton(
                              onPressed: (){
                                Navigator.pop(context);
                              },
                              child: Text('Cancel'))
                        ],)

                      ],

                    )
                  );
                });
          },
      child: Icon(Icons.add)
      ),
    );
  }
}
