package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  typedef door_e dar_t [2];
  parameter door_e DEF = D1;
  class base;
    extern function void open(dar_t d);
  endclass
  function void base::open(dar_t d);
  endfunction
endpackage
package b;
  import a::*;
  class other;
    extern function void open(dar_t d);
  endclass
  function void other::open(dar_t d);
  endfunction
endpackage
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
