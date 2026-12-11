module top(input logic [4:0] i, output logic [4:0] o, output logic [4:0] o2);
  typedef struct packed { logic [3:0] a; logic b; } s_t;
  typedef s_t a_t;
  typedef a_t b_t;
  wire s_t w0;
  wire a_t w1;
  wire b_t w2;
  a_t v1;
  b_t v2;
  assign w0 = i;
  assign w1 = w0;
  assign w2 = w1;
  always_comb v1 = w2;
  always_comb v2 = v1;
  assign o = v2;
  assign o2 = {w1.a, w2.b};
endmodule
