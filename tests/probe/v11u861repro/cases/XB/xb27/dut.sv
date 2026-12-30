module sub #(parameter P);
  initial begin : b
    localparam L = 2;
    $my_t(L);
  end
endmodule
module top;
  sub #(1) u();
endmodule
