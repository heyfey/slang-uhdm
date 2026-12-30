module top;
  module inner;
    initial begin : b
      int k;
      k = 1;
      $display(k);
    end
  endmodule
  inner u();
endmodule
