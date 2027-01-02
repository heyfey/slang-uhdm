module top(input a, output b);
  if (1) begin : g
    not #(5) n (b, a);
  end
endmodule
