package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef enum logic [p::W-1:0] { A, B } e_t;
module top(input e_t a, output e_t b);
  assign b = a;
endmodule
