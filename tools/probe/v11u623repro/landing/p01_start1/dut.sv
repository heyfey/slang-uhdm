module top  (input logic [31:0] a_i, input logic [3:0] b_i, output logic [3:0] o [3][2]);
  
  for (genvar g = 1; g < 3; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{a_i[g*4 +: 4], b_i};
    assign o[g] = m;
  end
endmodule
