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
  parameter door_e MY = D2;
  class other;
    extern function void open(door_e d);
  endclass
  function void other::open(door_e d);
  endfunction
endpackage
package c;
  import a::*;
  import b::*;
  function automatic door_e cf(door_e d);
    return d;
  endfunction
endpackage
module top;
  import a::*;
  base h;
  initial h = new;
endmodule
