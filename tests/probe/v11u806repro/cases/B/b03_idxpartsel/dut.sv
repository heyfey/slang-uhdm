module dut(input logic [7:0] a, input logic [1:0] i, output logic [1:0][3:0] y);
  assign y = '{1: a[i*2+:4], default: a[7:4]};
endmodule
