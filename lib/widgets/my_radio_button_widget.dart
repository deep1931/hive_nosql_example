import 'package:flutter/material.dart';

import '../modal/radio_button_modal.dart';

class MyRadioButtonWidget extends StatefulWidget {
  final List<RadioButtonModel>? options;
  final Function(int)? onItemSelected;

  const MyRadioButtonWidget({Key? key, this.options, this.onItemSelected})
      : super(key: key);

  @override
  createState() {
    return MyRadioButtonWidgetState();
  }
}

class MyRadioButtonWidgetState extends State<MyRadioButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.options!.length,
      itemBuilder: (BuildContext context, int index) {
        return InkWell(
          onTap: () {
            setState(() {
              for (var element in widget.options!) {
                element.isSelected = false;
              }
              widget.options![index].isSelected = true;

              widget.onItemSelected!(index);
            });
          },
          child: CircleRadioButtonItem(widget.options![index]),
        );
      },
    );
  }
}

class CircleRadioButtonItem extends StatelessWidget {
  final RadioButtonModel _item;

  const CircleRadioButtonItem(this._item, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(15.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          Container(
            height: 50.0,
            width: 50.0,
            child: Center(
              child: Text(_item.buttonText,
                  style: TextStyle(
                      color: _item.isSelected ? Colors.white : Colors.black,
                      //fontWeight: FontWeight.bold,
                      fontSize: 18.0)),
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _item.isSelected ? Colors.blueAccent : Colors.transparent,
              border: Border.all(
                  width: 1.0,
                  color: _item.isSelected ? Colors.blueAccent : Colors.grey),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(left: 10.0),
            child: Text(_item.text),
          )
        ],
      ),
    );
  }
}