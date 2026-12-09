/*
When updating mydata.txt, drag it into processing again to refresh it then commit
to keep up to date
*/

// Dear Data 100 - My Phone Unlocks acrosss 18/10/26 to 6/12/26, 105 data items collected
// Every time I unlocked my phone becomes one "app icon" on a phone home screen.
//   colour  = why I unlocked it
//   letters = first two letters of the first app I opened (key at the bottom)
//   order   = time order, reading left to right, top to bottom
//   white outline = a late-night unlock (between midnight and 6am)
//
// Unlock class is in its own tab (Unlock).



/*
unlocks is an empty list that will hold all your Unlock objects. An ArrayList can grow as you add things to it. 
<Unlock> means it can only hold Unlock objects.
count starts at 0 and will count how many unlocks are loaded.
Both are declared outside any method, so setup() and draw() can both use them.
*/
ArrayList<Unlock> unlocks = new ArrayList<Unlock>();
int count = 0;

void setup() {
  
  //makes the window 1000 pixels wide and 680 tall.
  size(1000, 680);
  

  /*
  one line of the file goes into each element of the array
  This reads the file from the data folder. Each line of the file becomes one item in the array lines:

  lines[0] is the header, date,time,place,firstApp,reason.
  lines[1] is 18/10/2026,02:30,home,instagram,habit, and so on.
  */
  
  String[] lines = loadStrings("mydata.txt");   //Loads every line from my file.


  // where the first icon goes (50 pixels from the left and 100 from the top).
  float x = 50;
  float y = 100;


  // start at 1 to skip the header line (This loops through every line. It starts at 1, not 0, to skip the header line).
  for (int i = 1; i < lines.length; i = i + 1) {
    String[] toks = split(lines[i], ",");      
    /*
    This cuts the line at each comma into pieces:

    toks[0] = "18/10/2026" (date)
    toks[1] = "02:30" (time)
    toks[2] = "home" (place)
    toks[3] = "instagram" (app)
    toks[4] = "habit" (reason)
    */

    if (toks.length == 5) {      //This is a safety check. It only carries on if the line has exactly 5 pieces, so a blank or broken line is skipped.
      Unlock u = new Unlock(toks[0], toks[1], toks[2], toks[3], toks[4], x, y);      //This is where an object is created. new Unlock(...) runs the constructor, which fills in a new object with this line's data and position. The new object is stored in u.
      unlocks.add(u);
      count = count + 1;        //This adds the object to the list and adds 1 to the count.

      /*
      This moves the position along for the next icon. Each icon is 50 wide, so stepping 62 leaves a 12-pixel gap. When x passes 950, it has reached the right edge, so x goes back to 50 and y 
      moves down 62 to start a new row. That gives 15 icons per row, and 105 ÷ 15 = 7 rows.
      move along for the next icon and start a new row when we reach the edge
      */
      x = x + 62;
      if (x > 950) {
        x = 50;
        y = y + 62;
      }
    }
  }
}


void draw() {
  background(30);  // dark phone wallpaper

  // title
  fill(255);
  textAlign(LEFT, CENTER);
  textSize(22);
  text("My phone unlocks: " + count + " times", 50, 50);
  //This draws the title in white. The + joins text and the number together, so it shows "My phone unlocks: 105 times".

  // every object draws itself
  /*
  This is where the objects display the data. This is a for-each loop, which you can read as "for each Unlock u in the list unlocks, tell it to display itself". 
  Each of the 105 objects runs its own display() method using its own data, so each one draws a different icon.
  */
  for (Unlock u : unlocks) {
    u.display();
  }

  //This calls the method that draws the key at the bottom.
  drawLegend();
}


void drawLegend() {
  //drawLegend() calls legendItem ten times, once for each reason, moving 92 pixels to the right each time. Then it writes the two lines of text explaining the letters.
  textSize(12);
  textAlign(LEFT, CENTER);
  legendItem(50,  "message",       color(50, 120, 220));
  legendItem(142, "study",         color(40, 160, 90));
  legendItem(234, "music",         color(150, 90, 200));
  legendItem(326, "social",        color(240, 120, 180));
  legendItem(418, "shopping",      color(240, 170, 30));
  legendItem(510, "habit",         color(130, 80, 40));
  legendItem(602, "search",        color(30, 180, 200));
  legendItem(694, "reply",         color(20, 60, 130));
  legendItem(786, "other",         color(150));
  legendItem(878, "entertainment", color(230, 80, 70));

  // key for the letters on the icons
  fill(200);
  text("Letters = the first app I opened:  am: amazon,  ca: camera,  ch: chrome,  di: discord,  gm: gmail,  in: instagram,  ma: maps,  ne: next,  ou: outlook", 50, 610);
  text("ph: photos,  pl: playstation,  re: reddit,  se: settings,  sn: snapchat,  sp: spotify,  su: subway surfers,  ti: tiktok,  wh: whatsapp,  yo: youtube", 50, 632);
}

// draws one coloured square and its label
/*
KEY
This is a method with three parameters: where to draw (x), what to write (label) and which colour (c). It draws one small coloured square with its word next to it.
drawLegend() calls legendItem ten times, once for each reason, moving 92 pixels to the right each time. Then it writes the two lines of text explaining the letters.
*/
void legendItem(float x, String label, color c) {
  noStroke();
  fill(c);
  rect(x, 560, 14, 14);
  fill(255);
  text(label, x + 18, 567);
}


/*
One unlock, start to finish

Here's what happens to your very first unlock:

1. Read: the file line is 18/10/2026,02:30,home,instagram,habit.
2. Split: split cuts it into 5 pieces.
3. Create: new Unlock("18/10/2026", "02:30", "home", "instagram", "habit", 50, 100) makes an object, and the constructor stores everything in its fields.
4. Store: the object is added to the unlocks list.
5. Draw: in draw(), the loop reaches this object and calls display().
The hour is 2, which is less than 6, so it gets a white outline.
getColour() checks the reason, "habit", and returns brown.
A brown square is drawn at (50, 100).
"instagram" becomes "in", written in the middle.

All 105 unlocks go through exactly the same steps, with their own data.
*/













/*
Scamper Explain

I collected data about the first app opened every time I unlocked my phone. I created a class called Unlock, where each object represents one unlock event.
I load the data from a text file and create an object for each row and puts it into the unlocks ArrayList. The data is visualised as app icons on a phone home screen. Colour represents the reason for unlocking, the letters 
represent the first app opened, and a white outline indicates a late-night unlock. 




I used the idea of a phone home screen to represent my phone unlock data. Instead of showing each unlock as a circle or bar, I represented every unlock as an app icon.
The colour of each icon represents why I unlocked my phone, the letters show the first app I opened and the icons are arranged in chronological order from left to right and top to
bottom. Unlocks between midnight and 6am have a white outline to make them stand out.

You can see which colours appear most, which tells you why I unlock my phone the most.

Substiture


Combine - I combined several pieces of information into a single symbol. colour shows the reason, letters show the app, and a white outline shows if it was late at night (between 6am and midnight)


Adapt - adapted the idea of a smartphone home screen. Instead of each icon being a real app, each icon represents one phone unlock event from my dataset.


Modify - varied the fill colours of each icon by unlock reason


Put to another use - App icons normally launch apps, so using an icon grid to depict my personal data puts that visual layout to a new use.


Eliminate - Instead of putting the whole app name ("instagram", "whatsapp") into a small square, I  kept only the first two characters (app.substring(0, 2))


Rearrange - arranged the unlocks in sequence from left to right and top to bottom in time order as they appear in my dataset.

*/
