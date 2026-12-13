package pk;
  typedef enum logic [1:0] { E0, E1, E2, E3 } e_t;
  typedef struct packed {
    e_t e;
    logic signed [7:0] s;
    int i;
    logic [3:0][7:0] arr;
    logic [71:0] wide;
  } cfg_t;
  function automatic cfg_t mk(input logic [7:0] x);
    cfg_t r;
    r.e = E2;
    r.s = -8'sd3;
    r.i = 32'd77;
    r.arr = {x, x, 8'h01, 8'h02};
    r.wide = {x, 64'hdead_beef_0123_4567};
    return r;
  endfunction
endpackage
module m #(
  parameter pk::cfg_t A = pk::mk(8'h10),
  parameter pk::cfg_t B = A,
  parameter pk::cfg_t C = '0,
  parameter pk::cfg_t D = pk::cfg_t'(146'h1234),
  parameter bit SEL = 1'b0,
  parameter pk::cfg_t F = SEL ? pk::mk(8'h01) : pk::mk(8'h02)
) (
  output pk::e_t oe, output logic signed [7:0] os, output int oi,
  output logic [31:0] oarr, output logic [7:0] oel, output logic [71:0] owide,
  output logic [7:0] o_b, o_c, o_d, o_f);
  assign oe = A.e;
  assign os = A.s;
  assign oi = A.i;
  assign oarr = A.arr;
  assign oel = A.arr[1];
  assign owide = A.wide;
  assign o_b = B.s;
  assign o_c = C.s;
  assign o_d = D.s;
  assign o_f = F.s;
endmodule
module top (output pk::e_t e0, e1, output logic signed [7:0] s0, s1, output logic [71:0] w0, w1);
  m u0 (.oe(e0), .os(s0), .owide(w0));
  m #(.A(pk::mk(8'h7f)), .SEL(1'b1)) u1 (.oe(e1), .os(s1), .owide(w1));
endmodule
