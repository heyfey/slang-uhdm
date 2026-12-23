module dut (input logic [3:0] a, output logic [3:0] o);
  wire [$bits(logic [3:0])-1:0] w;
  assign w = a;
  assign o = w;
endmodule
