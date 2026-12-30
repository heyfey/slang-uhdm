module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  parameter P = 2;
  typedef enum logic [1:0] {E0, E1} e_t;
  foo u1(a ? c : 1'b0, b);
endmodule
