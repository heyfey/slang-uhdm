package p;
  typedef enum logic [1:0] { A, B } e_t;
endpackage
module top(output logic [3:0] w);
  assign w[1:0] = p::B;
endmodule
