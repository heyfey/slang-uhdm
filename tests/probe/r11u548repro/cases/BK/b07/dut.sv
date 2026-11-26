module dut (input logic [7:0] a, output logic [7:0] p);
  logic [$bits(logic [7:0])-1:0] w;
  assign w = a;
  assign p = w;
endmodule
