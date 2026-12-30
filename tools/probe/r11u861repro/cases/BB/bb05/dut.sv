module top;
  logic [7:0] a;
  always @(a) begin : blk
    $my_t(a);
    $display(a);
  end
endmodule
