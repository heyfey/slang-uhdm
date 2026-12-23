module dut(input logic [7:0] a, output logic [1:0][3:0] y);
  assign y = '{1: {a[0], a[1], a[3:2]}, default: a[7:4]};
endmodule
