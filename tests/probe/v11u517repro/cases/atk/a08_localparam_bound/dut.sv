module m #(parameter int N = 2) (output logic [7:0] o);
  localparam int L = N + 1;
  typedef struct packed { logic a; } e_t;
  typedef e_t [L-1:0] d_t;
  d_t x;
  assign x = '1;
  assign o = 8'(x);
endmodule
module top (output logic [7:0] o);
  m #(.N(3)) u (.o(o));
endmodule
