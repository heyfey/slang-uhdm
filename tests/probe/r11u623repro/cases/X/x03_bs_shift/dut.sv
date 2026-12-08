module top #(parameter int K = 1) (input logic [15:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{{4{a_i[(g<<1)]}}, b_i};
    assign o[g] = m;
  end
endmodule
