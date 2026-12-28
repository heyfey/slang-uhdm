module top #(parameter P = 1) (input logic clk, rst, a, b, c, d);
  if (P) begin : g
    property q1;
      @(posedge clk) a |-> first_match(##[1:2] b);
    endproperty
    assert property (q1);
  end
endmodule
