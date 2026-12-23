module dut(input logic [7:0] a, input logic c, output logic [7:0] y);
  assign y = c ? '{7: a[0], default: a[1]} : 8'h00;
endmodule
