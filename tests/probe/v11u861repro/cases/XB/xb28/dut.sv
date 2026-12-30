module a;
  b u();
  initial begin : bl
    localparam L = 2;
    $my_t(L);
  end
endmodule
module b;
  a u();
endmodule
