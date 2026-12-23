module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  assign y = '{7: a[0], 6: a[1], default: 1'b0};
endmodule
