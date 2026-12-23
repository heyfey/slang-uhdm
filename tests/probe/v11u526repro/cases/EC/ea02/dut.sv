// signed'() of a literal whose top bit is set
module top(output logic [3:0] o);
  typedef enum logic signed [3:0] { A = signed'(4'hF), B = signed'(4'h3), C = signed'(4'b1000) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
