package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  typedef struct packed { door_e k; bit v; } wr_t;
  parameter door_e DEF = D1;
  class base;
    extern function void open(wr_t d);
  endclass
  function void base::open(wr_t d);
  endfunction
endpackage
package b;
  import a::*;
  class other;
    extern function void open(wr_t d);
  endclass
  function void other::open(wr_t d);
  endfunction
endpackage
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
