module top;
  module inner;
    int k;
    initial begin : b
      k = 1;
      $my_t(k);
    end
  endmodule
  inner u();
endmodule
