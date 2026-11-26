module dut (input logic [7:0] a, output logic [$bits(logic [1:0][3:0][7:0])-1:0] p);
  assign p = {8{a}};
endmodule
