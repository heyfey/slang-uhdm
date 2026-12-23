localparam N = {1'b0, 2};
module GOOD(); endmodule
module top();
  for (genvar i = 0; i < N; i++) begin : g
    GOOD good();
  end
endmodule
