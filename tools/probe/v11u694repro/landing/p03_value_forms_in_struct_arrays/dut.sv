package pk;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef struct packed { logic [7:0] a; logic [3:0] b; e_t e; logic signed [3:0] s; } r_t;
  localparam logic [7:0] K = 8'h21;
  localparam int N = 3;
  parameter r_t V_SIZED [2] = '{'{a: 8'h01, b: 4'h2, e: E1, s: 4'sh3}, '{a: 8'h04, b: 4'h5, e: E2, s: -4'sd1}};
  parameter r_t V_UNSIZED [2] = '{'{a: 1, b: 2, e: E0, s: 3}, '{a: 'h4, b: 'd5, e: E1, s: -1}};
  parameter r_t V_FILL [2] = '{'{a: '1, b: '0, e: E2, s: '1}, '{a: 'x, b: 'z, e: E0, s: '0}};
  parameter r_t V_PARAM [2] = '{'{a: K, b: 4'h0, e: E0, s: 4'sh0}, '{a: K + 8'd1, b: N[3:0], e: E1, s: 4'sh1}};
  parameter r_t V_CAST [2] = '{'{a: 8'(N), b: 4'(K), e: e_t'(2'd1), s: 4'sh2}, '{a: 8'h00, b: 4'h0, e: e_t'(0), s: signed'(4'hf)}};
  parameter r_t V_EXPR [2] = '{'{a: {4'h1, 4'h2}, b: ~4'h3, e: E1, s: 4'sh1 <<< 1}, '{a: {2{4'h5}}, b: 4'h1 + 4'h2, e: (N > 2) ? E2 : E0, s: 4'sh0}};
  parameter r_t V_ONE = '{a: K, b: 4'h1, e: E1, s: 4'sh1};
endpackage
module dut import pk::*; (input logic i, output r_t o [6], output r_t o1);
  assign o[0] = V_SIZED[i];
  assign o[1] = V_UNSIZED[i];
  assign o[2] = V_FILL[i];
  assign o[3] = V_PARAM[i];
  assign o[4] = V_CAST[i];
  assign o[5] = V_EXPR[i];
  assign o1 = V_ONE;
endmodule
module top (input logic i, output pk::r_t a [6], output pk::r_t b [6], output pk::r_t a1, b1);
  for (genvar k = 0; k < 2; k++) begin : g
    if (k == 0) begin : z dut u (i, a, a1); end
    else begin : z dut u (~i, b, b1); end
  end
endmodule
