module top;
  int k;
  initial begin : b1
    int j;
    j = k;
    $my_t(j);
  end
endmodule
