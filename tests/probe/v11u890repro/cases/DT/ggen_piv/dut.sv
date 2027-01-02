module top(input a, output b);
  integer iv = 1;
  if (1) begin : g
    not #(iv) n (b, a);
  end
endmodule
