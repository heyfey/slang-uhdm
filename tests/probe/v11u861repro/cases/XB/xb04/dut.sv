module top;
  int k;
  initial begin : b1
    $my_t(k);
    k = 1;
  end
endmodule
