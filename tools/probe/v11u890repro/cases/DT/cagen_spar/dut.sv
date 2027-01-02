module top(input a, output b);
  specparam SP = 5;
  if (1) begin : g
    assign #SP b = a;
  end
endmodule
