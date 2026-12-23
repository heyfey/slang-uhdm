module dut(input logic [7:0] a, input logic b, output logic [7:0] y);
  assign y = '{7: b, default: 1'b0};
endmodule
