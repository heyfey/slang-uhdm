module top #(parameter int K = 1) (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2]);
  if (K == 1) begin : gi
    logic [3:0] m [2];
    assign m = '{a_i[K*4+1 +: 4], b_i};
    assign o = m;
  end
endmodule
