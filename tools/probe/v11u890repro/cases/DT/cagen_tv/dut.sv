module top(input a, output b);
  time tv;
  if (1) begin : g
    assign #(tv) b = a;
  end
endmodule
