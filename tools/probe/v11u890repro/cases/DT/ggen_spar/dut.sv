module top(input a, output b);
  specparam SP = 5;
  if (1) begin : g
    not #SP n (b, a);
  end
endmodule
