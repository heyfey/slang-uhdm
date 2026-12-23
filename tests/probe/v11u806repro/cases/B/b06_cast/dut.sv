module dut(input logic [7:0] a, output logic [1:0][3:0] y);
  assign y = '{1: 4'(a), default: a[7:4]};
endmodule
