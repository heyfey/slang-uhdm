module top;
  int k;
  initial begin : outer
    k = 0;
    begin : inner
      $my_t(k);
    end
  end
endmodule
