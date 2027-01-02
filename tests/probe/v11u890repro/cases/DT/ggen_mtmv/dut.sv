module top(input a, output b);
  integer iv = 1;
  if (1) begin : g
    not #(iv:2:3) n (b, a);
  end
endmodule
