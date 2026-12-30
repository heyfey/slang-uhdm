module sub #(parameter P = 1);
  initial begin : b
    int k;
    k = P;
    $my_t(k);
  end
endmodule
module top;
  sub #(1) u1();
  sub #(2) u2();
endmodule
