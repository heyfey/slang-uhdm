module top;
  logic [7:0] a;
  initial begin : blk
    int loc;
    $my_t(loc, a);
  end
endmodule
