package a;
  typedef struct packed {
    logic [1:0] x;
    logic y;
  } door_s;
  parameter door_s DEF = '0;
  class base;
    extern function void open(door_s d);
  endclass
  function void base::open(door_s d);
  endfunction
endpackage
package b;
  import a::*;
  class other;
    extern function void open(door_s d);
  endclass
  function void other::open(door_s d);
  endfunction
endpackage
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
