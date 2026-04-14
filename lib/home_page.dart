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
        title: Text('Your Notes'),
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
                 ////update
                 onTap: (){
                   titleController.text = listNotes[index].title;
                   descController.text = listNotes[index].desc;
                   showModalBottomSheet(
                       context: context,
                       isScrollControlled: true,
                       builder: (_){
                         return bottomSheetContent(isUpdate: true, mIndex: index);
                       });
                 },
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
                 title: Text(
                   listNotes[index].title,
                   style: TextStyle(fontWeight: FontWeight.bold),
                 ),
                 subtitle: Text(
                     createdAtTime,
                   style: TextStyle(color: Colors.grey),
                 ),
                 trailing: IconButton(
                     onPressed: (){
                       ///delete
                       listNotes.removeAt(index);
                       setState(() {

                       });
                     },
                     icon: Icon(Icons.delete, color: Colors.pink.withOpacity(0.3),size: 30,)),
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
            titleController.text = "";
            descController.text = "";

            showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_){
                  return bottomSheetContent();
                });
          },
      child: Icon(Icons.add)
      ),
    );
  }
  Widget bottomSheetContent({bool isUpdate = false, int mIndex = -1}){
    return Container(
        height: MediaQuery.of(context).size.height*0.5+MediaQuery.of(context).viewInsets.bottom,
        padding: EdgeInsets.only(top: 11, left: 11, right: 11, bottom: 11+MediaQuery.of(context).viewInsets.bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.edit_note),
                  SizedBox(width: 8,),
                  Text(isUpdate ? "Update Notes" : "Add Note", style: TextStyle(fontSize: 25),),

                ]),
            SizedBox(height: 20,),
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
                      var mNote = NoteModel(
                          title: titleController.text,
                          desc: descController.text,
                          createdAt: DateTime.now().microsecondsSinceEpoch);

                      if(isUpdate){
                        listNotes[mIndex] = mNote;
                      } else {
                        listNotes.add(mNote);
                      }

                      setState(() {

                      });

                      Navigator.pop(context);
                    },
                    child: Text(!isUpdate ? 'Add' : 'Update')),
                ElevatedButton(
                    onPressed: (){
                      Navigator.pop(context);
                    },
                    child: Text('Cancel'))
              ],)

          ],

        )
    );
  }
}


