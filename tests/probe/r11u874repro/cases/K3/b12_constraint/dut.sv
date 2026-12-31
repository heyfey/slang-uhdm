// K3: a class extends a class no file declares and holds a constraint on its own member
class c extends bar;
  rand int x;
  constraint k { x < 3; }
endclass
