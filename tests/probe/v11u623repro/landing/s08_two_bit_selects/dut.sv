module top (input logic [31:0] a_i, input logic [3:0] b_i, output logic o [2][2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    logic m [2];
    assign m = '{a_i[g*4], a_i[g+1]};
    assign o[g] = m;
  end
endmodule
