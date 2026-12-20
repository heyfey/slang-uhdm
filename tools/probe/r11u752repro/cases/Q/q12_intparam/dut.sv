package pk;
  parameter int N = 3;
endpackage
module top(output int o [2]);
  if (1) begin : g
    assign o = '{default: pk::N};
  end
endmodule
