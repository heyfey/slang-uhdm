module dut #(parameter int W = 8) (input logic [7:0] a, output logic [$bits(logic [W-1:0])-1:0] p);
  assign p = a;
endmodule
