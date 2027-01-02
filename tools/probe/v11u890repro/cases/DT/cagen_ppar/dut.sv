module top(input a, output b);
  parameter P = 2;
  if (1) begin : g
    assign #(P) b = a;
  end
endmodule
