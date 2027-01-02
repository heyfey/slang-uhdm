module top(input a, output b);
  if (1) begin : g
    not #(0.1) n (b, a);
  end
endmodule
