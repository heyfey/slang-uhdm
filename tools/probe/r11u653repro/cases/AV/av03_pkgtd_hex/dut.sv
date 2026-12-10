package p;
  typedef enum logic [7:0] { A = 8'h3c, B = 8'd2, C } e_t;
endpackage
module top(output logic [7:0] w);
  p::e_t e;
  assign e = p::A;
  assign w = e;
endmodule
