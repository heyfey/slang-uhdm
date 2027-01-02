module top(input a, output b);
  real rv;
  if (1) begin : g
    assign #rv b = a;
  end
endmodule
