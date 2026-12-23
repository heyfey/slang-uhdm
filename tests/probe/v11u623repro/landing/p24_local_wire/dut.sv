module top  (input logic [31:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  logic [31:0] w; assign w = a_i;
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{w[g*4 +: 4], b_i};
    assign o[g] = m;
  end
endmodule
