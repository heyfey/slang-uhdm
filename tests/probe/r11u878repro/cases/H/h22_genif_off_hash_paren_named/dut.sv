module top #(parameter G = 0) (input [3:0] a, input c, output [3:0] q);
  if (G) begin : g
    foo #(4) u1 (.din(a), .clk(c), .q(q));
  end
endmodule
