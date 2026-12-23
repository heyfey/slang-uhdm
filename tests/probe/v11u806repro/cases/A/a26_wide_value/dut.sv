module dut(input logic [7:0] a, input logic [7:0] b, input logic [3:0] c, output logic [7:0] y);
  assign y = '{7: a[1] | a[2], 6: b[7], default: ~a[0]};
endmodule
