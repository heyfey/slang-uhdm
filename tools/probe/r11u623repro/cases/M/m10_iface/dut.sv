interface ifc(input logic [15:0] a_i, input logic [3:0] b_i);
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{a_i[g*4 +: 4], b_i};
  end
endinterface
module top(input logic [15:0] a_i, input logic [3:0] b_i);
  ifc u(.a_i, .b_i);
endmodule
