package p;
  typedef enum {
    A0,
    A1
  } e_t;
  typedef enum bit [1:0] {
    B0,
    B1,
    B2
  } b_t;
  typedef enum {
    C0,
    C1
  } c_t;
  typedef struct packed {
    bit a;
    bit b;
  } s_t;
  parameter e_t P = A1;
  parameter b_t Q = B2;
  localparam c_t R = C1;
  parameter s_t S = 2'b10;
  class c;
    extern function new(b_t first = B0);
    extern function void f(input e_t d = A0, ref int r);
    extern task t(s_t s);
    extern function c_t only_ret();
    function void inb(c_t x);
    endfunction
  endclass
  function c::new(b_t first = B0);
  endfunction
  function void c::f(input e_t d = A0, ref int r);
    c_t local_only;
    local_only = C0;
  endfunction
  task c::t(s_t s);
  endtask
  function c_t c::only_ret();
    return C1;
  endfunction
endpackage
module leaf #(
    parameter p::e_t LP = p::A0
) ();
  import p::*;
  localparam b_t MINE = B1;
  c x;
  initial x = new;
endmodule
module top;
  import p::P;
  import p::Q;
  p::c y;
  int k;
  leaf #(.LP(p::A1)) u0 ();
  leaf u1 ();
  initial begin
    y = new(p::B1);
    y.f(P, k);
  end
endmodule
