module dut (input logic [7:0] a, output logic [$bits(logic [15:0])-1:0] p);
  assign p = {2{a}};
endmodule
