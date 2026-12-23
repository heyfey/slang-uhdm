// signed'() of octal and decimal sized literals with the top bit set
module top(output logic [5:0] o);
  typedef enum logic signed [5:0] { A = signed'(6'o77), B = signed'(6'o41), C = signed'(5'd20), D = signed'(4'sd7) } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
