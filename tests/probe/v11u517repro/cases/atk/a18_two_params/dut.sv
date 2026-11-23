module m #(parameter int N = 2, parameter int M = 1) (output logic [7:0] o);
  typedef enum logic { X, Y } e_t;
  typedef e_t [N+M-1:M] d_t;
  d_t x;
  assign x = '1;
  assign o = 8'(x);
endmodule
module top (output logic [7:0] o);
  m #(.N(3), .M(2)) u (.o(o));
endmodule
