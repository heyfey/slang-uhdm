module top(output int o);
  localparam int A = 1, B = 0;
  if (1) begin : g
    localparam int P = A -> B;
    assign o = P;
  end
endmodule
