package p;
  typedef logic [3:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
package q;
  typedef logic [3:0] ele_t;
  typedef ele_t [2:0] sh_t;
  typedef p::ele_t [1:0] cross_t;
endpackage
typedef logic [3:0] uele_t;
typedef uele_t [1:0] ush_t;
module m_exp (input logic [7:0] r, output logic [7:0] o);
  import p::sh_t;
  sh_t v;
  assign v = r;
  assign o = v;
endmodule
module m_wild (input logic [7:0] r, output logic [7:0] o);
  import p::*;
  sh_t v;
  always_comb v = r;
  assign o = v;
endmodule
module m_two (input logic [7:0] r, input logic clk, output logic [7:0] o, output logic [11:0] o2);
  p::sh_t v;
  q::sh_t w;
  q::cross_t x;
  ush_t u;
  always_ff @(posedge clk) begin
    v[0] <= r[3:0];
    v[1] <= r[7:4];
  end
  assign w = {r, r[3:0]};
  assign x = r;
  assign u = r;
  assign o = v ^ x ^ u;
  assign o2 = w;
endmodule
module m_gen (input logic [7:0] r, output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    p::sh_t v;
    assign v = r;
    assign o[i] = v;
  end
endmodule
module m_fn (input logic [7:0] r, output logic [7:0] o);
  function automatic p::sh_t f(input p::sh_t a);
    p::sh_t t;
    t = a;
    t[0] = a[1];
    return t;
  endfunction
  assign o = f(r);
endmodule
module top (input logic [7:0] r, input logic clk, output logic [7:0] o [7], output logic [11:0] o2);
  m_exp a0 (r, o[0]);
  m_wild a1 (r, o[1]);
  m_two a2 (r, clk, o[2], o2);
  m_gen a3 (r, o[3:4]);
  m_fn a4 (r, o[5]);
  m_exp a5 (~r, o[6]);
endmodule
