module top;
  int k;
  initial begin : b1
    k = 1;
    $my_t(k);
  end
  initial begin : b2
    k = 1;
    $my_t(k);
  end
endmodule
