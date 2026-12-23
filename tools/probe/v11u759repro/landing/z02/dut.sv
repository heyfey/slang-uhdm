package p;
  class item;
    int id;
    string name;
  endclass
  typedef int unsigned count_t;
  bit flag;
  logic [3:0] nib;
  int counter = 3;
  integer legacy;
  byte b;
  shortint si;
  longint li;
  string label = "x";
  real ratio = 1.5;
  time stamp;
  item it;
  item pool[$];
  count_t total;
  int tbl[4];
  function automatic int bump();
    counter++;
    return counter;
  endfunction
  class holder;
    item held;
    extern function new(string n);
  endclass
  function holder::new(string n);
    item tmp;
    int k;
    tmp = new;
    tmp.name = n;
    k = bump();
    tmp.id = k;
    held = tmp;
  endfunction
endpackage
module user;
  import p::*;
  holder h;
  initial begin
    h = new("a");
    it = h.held;
    flag = 1'b1;
    $display("%0d %s %0d", it.id, label, total);
  end
endmodule
module top;
  user u ();
  initial p::nib = 4'h3;
endmodule
