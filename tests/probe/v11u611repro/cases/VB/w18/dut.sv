module dut #(parameter int W = 8) (input logic [W-1:0] a [2], output logic [W-1:0] y);
  typedef enum int {E0, E1, E2, E3, E4} e_t;
  assign y = a[1][0+:E4/2];
endmodule
