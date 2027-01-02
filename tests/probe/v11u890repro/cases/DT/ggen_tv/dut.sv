module top(input a, output b);
  time tv;
  if (1) begin : g
    not #(tv) n (b, a);
  end
endmodule
