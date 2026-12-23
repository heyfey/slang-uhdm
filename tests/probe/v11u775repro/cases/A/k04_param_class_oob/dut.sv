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
  class other #(int W = 1);
    extern function void open(door_e d);
  endclass
  function void other::open(door_e d);
  endfunction
  typedef other#(2) o2_t;
endpackage
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
