module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  if (1) begin : g
    localparam int Q = P + 1;
    assign o = Q;
  end
endmodule
