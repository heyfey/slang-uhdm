module a;
  b u();
  initial begin : bl
    int k;
    k = 1;
    $my_t(k);
  end
endmodule
module b;
  a u();
endmodule
