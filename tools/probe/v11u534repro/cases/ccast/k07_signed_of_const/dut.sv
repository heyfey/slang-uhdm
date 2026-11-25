module dut(input logic [7:0] a, output logic signed [7:0] y);
  assign y = signed'(const'(a));
endmodule
