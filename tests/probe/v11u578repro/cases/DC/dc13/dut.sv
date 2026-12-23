module sub(input logic [63:0] a, output logic [63:0] c);
  assign c = a;
endmodule
module dut(output logic [63:0] c);
  sub u(.a({1, 2}), .c);
endmodule
