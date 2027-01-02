module top(input a, output b);
  localparam L = 4;
  if (1) begin : g
    not #L n (b, a);
  end
endmodule
