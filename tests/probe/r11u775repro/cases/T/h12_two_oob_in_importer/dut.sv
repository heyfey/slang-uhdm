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
    extern function void close(door_e d);
  endclass
  function void other::close(door_e d);
  endfunction
  function void other::open(door_e d);
  endfunction
endpackage
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
