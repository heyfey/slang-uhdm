module top(input a, output b);
  integer iv = 1;
  if (1) begin : g
    not #(top.iv) n (b, a);
  end
endmodule
