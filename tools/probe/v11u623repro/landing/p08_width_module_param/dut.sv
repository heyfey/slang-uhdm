module top #(parameter int W = 4) (input logic [31:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{a_i[g*4 +: W], b_i};
    assign o[g] = m;
  end
endmodule
