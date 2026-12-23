module dut(input logic [7:0] a, output logic [3:0] y);
  assign y = 4'(const'(a));
endmodule
