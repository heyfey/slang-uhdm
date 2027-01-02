module top(input a, output b);
  real rv;
  if (1) begin : g
    not #rv n (b, a);
  end
endmodule
