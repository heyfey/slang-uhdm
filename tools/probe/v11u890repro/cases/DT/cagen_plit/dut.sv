module top(input a, output b);
  if (1) begin : g
    assign #(5) b = a;
  end
endmodule
