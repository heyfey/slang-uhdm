module top(input a, output b);
  if (1) begin : g
    assign #(1,2) b = a;
  end
endmodule
