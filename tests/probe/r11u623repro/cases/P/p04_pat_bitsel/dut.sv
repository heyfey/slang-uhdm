module top(input logic [7:0] a_i, input logic b_i, output logic o [2][2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    logic m [2];
    assign m = '{a_i[g*4], b_i};
    assign o[g] = m;
  end
endmodule
