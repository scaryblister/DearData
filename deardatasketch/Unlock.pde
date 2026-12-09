//  the class: one Unlock = one observation 


/*
A class is a blueprint. class Unlock describes what one unlock is: what information it holds and what it can do. 
On its own, the class doesn't draw anything.
Class = Car blueprint
Object = Actual car

An object is one thing made from that blueprint. My sketch makes 105 Unlock objects, one for each time I unlocked my phone. They all have the same structure but different data inside.

A good comparison is a form. The class is a blank form with boxes for date, time, place, app and reason. Each object is one filled-in copy.

The Unlock class represents one phone unlock event. Every row in my dataset is stored as an Unlock object.
*/
class Unlock {
  // fields
  String date;
  String time;
  String place;
  String app;
  String reason;
  float x;
  float y;
  
  /*
  ^^^
  |||
  |||
  These are the fields: the boxes on the form. Every object has its own copy of each one.
  The first five hold the data from one line of your file. They're String
  x and y are where this icon goes on the screen. They're float
  */



  // constructor: copies one row of data into this object
  /*
  This is the constructor which fills in the 'form'
  t has the same name as the class and no return type.
  It runs automatically whenever new Unlock(...) is called.
  The values in the brackets (d, t, p and so on) are passed in. Each line copies one into a field, so date = d; means "store the date I was given in this object's date field".
  */
  Unlock(String d, String t, String p, String a, String r, float xPos, float yPos) {
    date = d;
    time = t;
    place = p;
    app = a;
    reason = r;
    x = xPos;
    y = yPos;
  }



  // returns a colour for this unlock's reason
  
  /*
  This is a method, something the object can do. It works out what colour the unlock should be.

  -color before the name means the method gives back (returns) a colour.
  -It starts with grey, color(150), for anything not on the list, such as "other".
  -It then checks the object's reason one option at a time. For text, you compare with .equals(), not ==.
  -When it finds a match, it changes c to that colour, for example red for entertainment.
  -return c; hands the colour back to whatever asked for it.
  */
  color getColour() {
    color c = color(150);  // other
    if (reason.equals("entertainment")) {
      c = color(230, 80, 70);
    } else if (reason.equals("message")) {
      c = color(50, 120, 220);
    } else if (reason.equals("study")) {
      c = color(40, 160, 90);
    } else if (reason.equals("music")) {
      c = color(150, 90, 200);
    } else if (reason.equals("social")) {
      c = color(240, 120, 180);
    } else if (reason.equals("shopping")) {
      c = color(240, 170, 30);
    } else if (reason.equals("habit")) {
      c = color(130, 80, 40);
    } else if (reason.equals("search")) {
      c = color(30, 180, 200);
    } else if (reason.equals("reply")) {
      c = color(20, 60, 130);
    }
    return c;
  }




  // draws this unlock as an app icon
  void display() {
    // late-night unlocks (before 6am) get a white outline (If the unlock was before 6am, the icon gets a white (255) outline that is 3 pixels thick. Otherwise, it has no outline.)
    int hour = int(time.substring(0, 2));    // time.substring(0, 2) takes the first two characters of the text, so "02:30" becomes "02".     int(...) turns the text "02" into the number 2.
    if (hour < 6) {
      stroke(255);
      strokeWeight(3);
    } else {
      noStroke();
    }



  //This calls the object's own getColour() method and fills with that colour. It then draws a 50×50 square, with this object's x and y as the top-left corner.
    fill(getColour());
    rect(x, y, 50, 50);

    // first two letters of the app in the middle of the icon
    fill(255);
    textSize(22);
    textAlign(CENTER, CENTER);
    text(app.substring(0, 2), x + 25, y + 25);
    
    /*
    x + 25, y + 25 is the centre, because the square is 50 wide.
    app.substring(0, 2) takes the first two letters of the app, so "instagram" becomes "in".
    */
  }
}




/*
The sketch does three jobs, in this order:

1. Read the data. It opens mydata.txt, which holds 106 lines: the header plus 105 unlocks.
2. Make objects. It turns each line into one Unlock object and puts it in a list.
3. Draw them. It tells each object to draw itself as an app icon, then draws the key at the bottom.
*/


/*
Questions

"Where's your class?"
"It's the Unlock tab. It has fields for the date, time, place, app and reason, plus x and y for its position."

"Where do you make objects?"
"In setup(), with new Unlock(...). It makes one object for each line of my data file, so 105 objects, and adds them to an ArrayList."

"How do the objects display the data?"
"In draw(), a for-each loop calls display() on every object. Each one draws a square coloured by its reason, with the app's letters, and an outline if it was before 6am."

"What does the constructor do?"
"It runs when I create an object, and copies the data I pass in into that object's fields."

"What does getColour() do?"
"It checks the object's reason and returns the matching colour."

"How did you collect the data?"
"Every time I unlocked my phone, I noted the date, time, where I was, the first app I opened and why."
*/
