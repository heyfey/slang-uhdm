package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  typedef struct packed {
    bit x;
    bit y;
  } st_t;
  parameter door_e DEF = D1;
  parameter st_t SDEF = 2'b01;
  class base;
    extern virtual function void open(door_e d);
  endclass
  function void base::open(door_e d);
  endfunction
  function automatic bit af(st_t s);
    return s.x;
  endfunction
endpackage
package b;
  import a::*;
  parameter door_e MY = D2;
  class derived extends base;
    extern virtual function void open(door_e d);
    extern function void put(st_t s);
  endclass
  function void derived::open(door_e d);
  endfunction
  function void derived::put(st_t s);
  endfunction
endpackage
package c;
  import a::*;
  import b::*;
  parameter door_e CP = MY;
  function automatic door_e cf(door_e d);
    return d;
  endfunction
  class zed;
    function void inb(door_e d);
    endfunction
  endclass
endpackage
interface ifc;
  import a::*;
  parameter door_e IP = DEF;
  parameter st_t IS = SDEF;
endinterface
module leaf #(
    parameter a::door_e LP = a::D0
) ();
  import c::*;
  localparam a::door_e L2 = CP;
endmodule
module top;
  import b::*;
  derived h;
  ifc i0 ();
  leaf u0 ();
  leaf #(.LP(a::D2)) u1 ();
  initial h = new;
endmodule
