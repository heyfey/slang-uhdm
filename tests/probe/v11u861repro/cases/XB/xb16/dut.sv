module top;
  module inner;
    initial begin : b
      int k;
      k = 1;
      $my_t(k);
    end
  endmodule
  inner u();
endmodule
