package pa;
  typedef struct packed { logic [7:0] a; logic [3:0] b; int unsigned n; } s_t;
  typedef struct packed { s_t in; logic [1:0] k; } w_t;
  localparam s_t S0 = '{a: 8'h5A, b: 4'h3, n: 4};
  localparam s_t S1 = '{a: 8'h11, b: 4'hF, n: 2};
  localparam w_t W0 = '{in: '{a: 8'h01, b: 4'h2, n: 1}, k: 2'b10};
  function automatic s_t bump(s_t c);
    bump = c;
    bump.b = c.b | 4'h8;
  endfunction
  function automatic s_t pick(s_t x, s_t y);
    pick = x;
    pick.a = y.a;
  endfunction
  function automatic w_t wrap(w_t w);
    wrap = w;
    wrap.k = 2'b01;
  endfunction
  function automatic logic [7:0] geta(s_t c);
    return c.a;
  endfunction
  localparam s_t F0 = bump(S0);
  localparam s_t F1 = bump(S0);
  localparam s_t F2 = pick(S0, S1);
  localparam w_t F3 = wrap(W0);
  localparam logic [7:0] F4 = geta(S1);
  localparam s_t F5 = bump(F0);
endpackage
package pb;
  localparam pa::s_t G0 = pa::bump(pa::S1);
endpackage
module m1 import pa::*; (output logic [7:0] o [6]);
  assign o[0] = F0.a;
  assign o[1] = {4'd0, F1.b};
  assign o[2] = F2.a;
  assign o[3] = {6'd0, F3.k};
  assign o[4] = F4;
  assign o[5] = F5.a;
endmodule
module m2 (output logic [7:0] o [2]);
  assign o[0] = pa::F0.a;
  assign o[1] = pb::G0.a;
endmodule
module top (output logic [7:0] x [6], output logic [7:0] y [2]);
  m1 u1 (.o(x));
  m2 u2 (.o(y));
endmodule
