module top(input a, input [3:0] d, output b);
  if (1) begin : g
    not #d n (b, a);
  end
endmodule
