module top(input logic [15:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2]);
  if (1) begin : gi
    logic [3:0] m [2];
    assign m = '{a_i[1*4 +: 4], b_i};
    assign o = m;
  end
endmodule
