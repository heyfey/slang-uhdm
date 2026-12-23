module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  assign y = '{default: 2'sb01, 7: a[0]};
endmodule
