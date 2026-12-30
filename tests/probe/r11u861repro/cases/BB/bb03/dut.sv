module sub #(parameter P = 1);
  logic [7:0] a;
  initial begin : blk
    $my_t(P, a);
  end
endmodule
module top;
  sub #(.P(2)) u1();
  sub #(.P(3)) u2();
endmodule
