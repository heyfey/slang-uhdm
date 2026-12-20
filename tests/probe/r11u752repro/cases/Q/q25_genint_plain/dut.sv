package pk;
  parameter int N = 3;
endpackage
module top(output int o);
  if (1) begin : g
    assign o = pk::N;
  end
endmodule
