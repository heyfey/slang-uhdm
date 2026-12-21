package a;
  typedef union packed {
    logic [1:0] x;
    logic [1:0] y;
  } door_e;
  parameter door_e DEF = 2'b01;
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
