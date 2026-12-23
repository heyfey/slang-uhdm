package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  parameter door_e DEF = D1;
  class base;
  endclass
endpackage
package b;
  import a::*;
  class other;
    extern function void open(door_e d);
  endclass
  function void other::open(door_e d);
  endfunction
  class two;
    extern function void shut(door_e d);
  endclass
  function void two::shut(door_e d);
  endfunction
endpackage
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
