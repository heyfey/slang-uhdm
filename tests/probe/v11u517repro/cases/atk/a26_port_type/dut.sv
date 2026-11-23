module m #(parameter int N = 2) (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic a; } e_t;
  typedef e_t [N-1:0] d_t;
  d_t x;
  always_comb x = d_t'(i);
  assign o = 8'(x);
endmodule
module top (input logic [7:0] i, output logic [7:0] o);
  m #(.N(3)) u (.i(i), .o(o));
endmodule
