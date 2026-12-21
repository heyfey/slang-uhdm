package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  parameter door_e DEF = D1;
  class base;
    extern function void open(door_e d);
  endclass
  function void base::open(door_e d);
  endfunction
endpackage
package b;
  import a::*;
  class other;
    extern function void open(door_e d);
  endclass
  function void other::open(door_e d);
  endfunction
endpackage
module sub;
  import a::*;
  base h;
endmodule
module top;
  sub s0 ();
  sub s1 ();
endmodule
