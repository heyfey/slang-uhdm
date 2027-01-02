module top(input a, output b);
  if (1) begin : g
    assign #(0.1) b = a;
  end
endmodule
