module top;
  parameter int a = 128;
  parameter int b = a + 1;
  typedef enum bit [b-1:0] { e0, e1 } e_t;
  e_t x;
  sub #(.N(b)) u();
endmodule
module sub #(parameter int N = 1); endmodule
