package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  typedef door_e alias_t;
  parameter alias_t DEF = D1;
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
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
