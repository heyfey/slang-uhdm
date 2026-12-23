module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  e_t e;
  assign e = e_t'('{1: a[0], default: a[1]});
  assign y = e;
endmodule
