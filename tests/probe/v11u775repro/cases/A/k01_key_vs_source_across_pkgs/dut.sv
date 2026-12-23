package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  parameter door_e DEF = D1;
  class z_cls;
    extern function void open(door_e d);
  endclass
  function void z_cls::open(door_e d);
  endfunction
endpackage
package b;
  import a::*;
  class a_cls;
    extern function void open(door_e d);
  endclass
  function void a_cls::open(door_e d);
  endfunction
endpackage
module top;
  import a::*;
  z_cls h;
  initial h = new;
endmodule
