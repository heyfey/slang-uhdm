package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  typedef enum {
    M0,
    M1
  } mode_e;
  parameter door_e DEF = D1;
  parameter mode_e MODE = M0;
  class base;
    extern virtual function void open(door_e d);
  endclass
  function void base::open(door_e d);
  endfunction
endpackage
package b;
  import a::*;
  class derived extends base;
    extern virtual function void open(door_e d);
  endclass
  function void derived::open(door_e d);
  endfunction
endpackage
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
