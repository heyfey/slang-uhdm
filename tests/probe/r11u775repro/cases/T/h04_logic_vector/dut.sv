package a;
  typedef logic [2:0] door_s;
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
