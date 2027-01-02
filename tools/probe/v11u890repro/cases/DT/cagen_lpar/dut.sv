module top(input a, output b);
  localparam L = 4;
  if (1) begin : g
    assign #L b = a;
  end
endmodule
