module top(input a, output b);
  if (1) begin : g
    not #(1:2:3) n (b, a);
  end
endmodule
