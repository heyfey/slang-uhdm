module top(input logic k, output logic [3:0] z);
  if (1) begin : blk
    enum logic [1:0] {W1 = 2'd1, W3 = 2'd3} p;
    logic [W3:0] v;
    assign p = W1;
    assign v = {4{k}};
    assign z = v;
  end
endmodule
