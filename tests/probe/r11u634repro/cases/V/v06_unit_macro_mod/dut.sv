`define XL 32
typedef logic [`XL-1:0] t_v;
module dut(input logic [31:0] a, output logic [31:0] y);
  t_v x;
  assign x = a;
  assign y = x;
endmodule
