module top (input logic a, b, c, clk);
  if (1) begin : g
    property q1;
      @(posedge clk) a |-> ##[1:2] b;
    endproperty
    assert property (q1);
  end
endmodule
