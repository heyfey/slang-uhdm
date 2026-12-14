package u;
  function automatic integer vbits(integer value);
    return (value == 1) ? 1 : $clog2(value);
  endfunction
  function automatic int twice(int v);
    return 2 * v;
  endfunction
endpackage
package pk;
  parameter int NS = 21;
  parameter int W = u::vbits(NS);
  parameter int REP = 32 / W;
  parameter int SUM = W + 3;
  parameter int MUL = W * 2;
  parameter int PLAIN = 6;
  parameter int DBL = u::twice(PLAIN);
  typedef logic [W-1:0] w_t;
  typedef logic [REP-1:0] rep_t;
  typedef logic [SUM-1:0] sum_t;
  typedef logic [MUL:1] mul_t;
  typedef logic [PLAIN-1:0] plain_t;
  typedef logic [DBL-1:0] dbl_t;
  typedef logic [u::twice(3)-1:0] direct_t;
  typedef struct packed { logic [REP-1:0] r; logic [W-1:0] w; } st_t;
  typedef enum logic [W-1:0] { A = 0, B = 1 } en_t;
  typedef logic [7:0] un_t [REP];
endpackage
module leaf import pk::*; #(parameter int LW = u::vbits(9), parameter int LD = 32 / LW)
  (input w_t a, input rep_t b, input sum_t c, input mul_t d, input plain_t e, input dbl_t f, input direct_t g,
   input st_t s, input en_t n, input logic [LD-1:0] ld, output logic [LW-1:0] o, output logic [REP-1:0] r);
  localparam int BW = 16 / LW;
  logic [BW-1:0] body_v;
  logic [0:REP-1] asc;
  un_t un;
  assign body_v = '0;
  assign asc = b;
  assign un[0] = 8'(a);
  assign o = LW'(a) ^ LW'(body_v) ^ LW'(ld);
  assign r = b ^ s.r ^ asc;
endmodule
module top import pk::*; (input w_t a, input rep_t b, input sum_t c, input mul_t d, input plain_t e, input dbl_t f,
  input direct_t g, input st_t s, input en_t n, input logic [7:0] ld, output logic [7:0] o0, o1, output logic [REP-1:0] r0, r1);
  leaf l0 (.a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .s(s), .n(n), .ld(ld), .o(o0[3:0]), .r(r0));
  leaf #(.LW(8)) l1 (.a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g), .s(s), .n(n), .ld(ld[3:0]), .o(o1), .r(r1));
  assign o0[7:4] = 4'h0;
endmodule
