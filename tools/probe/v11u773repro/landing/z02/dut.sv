package a;
  typedef enum {
    D0,
    D1,
    D2
  } door_e;
  typedef enum {
    M0,
    M1
  } mode_e;
  parameter door_e DEF = D1;
  parameter mode_e MODE = M0;
  class base;
    extern virtual function void open(door_e d);
  endclass
  function void base::open(door_e d);
  endfunction
endpackage
package b;
  import a::*;
  parameter door_e MY = D2;
  class derived extends base;
    extern virtual function void open(door_e d);
    extern function void set(a::mode_e m, door_e d2 = DEF);
  endclass
  function void derived::open(door_e d);
  endfunction
  function void derived::set(a::mode_e m, door_e d2 = DEF);
  endfunction
endpackage
program prog;
  import b::*;
  derived pd;
  initial pd = new;
endprogram
interface ifc;
  import a::*;
  import b::*;
  parameter door_e IP = MY;
endinterface
module top;
  import a::*;
  base h;
  ifc i0 ();
  prog p0 ();
  generate
    if (1) begin : g
      import b::*;
      derived dd;
      localparam door_e GL = DEF;
    end
  endgenerate
  initial h = new;
endmodule
