module top(input logic [7:0] a_i, input logic [3:0] b_i, input logic [1:0] s, output logic [3:0] o [2][2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{a_i[s*g +: 4], b_i};
    assign o[g] = m;
  end
endmodule
