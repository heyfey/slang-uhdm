module top #(parameter G = 1) (inout [3:0] ad, input [3:0] d, input en);
  if (G) begin : g
    pmos sw [3:0] (ad, d, en);
  end
endmodule
