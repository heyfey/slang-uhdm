module top;
  int k;
  initial begin : b1
    k = 1;
    $my_t(k);
  end : b1
endmodule
