localparam N = {2'd2};
module GOOD(); endmodule
module top();
  localparam M = N;
  for (genvar i = 0; i < M; i++) begin : g
    GOOD good();
  end
endmodule
