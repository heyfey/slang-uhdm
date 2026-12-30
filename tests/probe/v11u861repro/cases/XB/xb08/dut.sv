module sub;
  initial begin : b
    int k;
    k = 1;
    $my_t(k);
  end
endmodule
module top;
  sub u();
endmodule
