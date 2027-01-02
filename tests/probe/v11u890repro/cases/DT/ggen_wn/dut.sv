module top(input a, output b);
  wire [3:0] wn;
  if (1) begin : g
    not #(wn) n (b, a);
  end
endmodule
