function create_dialog(_messages){
    if (instance_exists(Obj_Dialogue)) return;
        
    var _inst = instance_create_depth(0, 0, 0, Obj_Dialogue);
    _inst.messages = _messages;
    _inst.current_message = 0;
}

Parchment_dialog = [
{
    name: "???",
    msg: "Howdy stranger!"
},
{
    name: "Quil",
    msg: "hello."
},
{
    name: "Parchment",
    msg: "The name's Parchment,"
},
{
    name: "Parchment",
    msg: "We don't see many of your kind 'round these parts."
},
{
    name: "Quil",
    msg: "'my' kind?"
},
{
    name: "Parchment",
    msg: "a pen, I mean. Its all graphite and paper for a hundred pages."
},
{
    name: "Quil",
    msg: "Well thats certainly different than where I come from."
},
{
    name: "Parchment",
    msg: "Fountain city?"
},
{
    name: "Quil",
    msg: "...How'd you know?"
},
{
    name: "Parchment",
    msg: "call it a lucky guess."
},
]
Cardstock_dia = [
{
    name: "???",
    msg: "Oh, hello dearie"
},

{
    name: "Cardstock",
    msg: "I'm Cardstock"
},

{
    name: "Quil",
    msg: "Nice to meet you, i'm Quil."
},
{
    name: "Cardstock",
    msg: "My son Notecard hasn't come home yet, if you see him, send him along would you?"
},
{
    name: "Quil",
    msg: "Sure."
},
]

stairwaytolv2 = [
{
    name: "Quil",
    msg: "..."
},
    
]

stairwaytolv1 = [
{
    name: "Quil",
    msg: "..."
},
    
]

