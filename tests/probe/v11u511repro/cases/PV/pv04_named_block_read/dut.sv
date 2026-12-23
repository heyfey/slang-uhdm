module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y;
  always_comb begin : blk
    if (t matches tagged a .v) begin : inner y = v + 4'd1; end
    else y = 4'd0;
  end
endmodule
