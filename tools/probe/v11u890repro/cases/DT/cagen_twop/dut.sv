module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  if (1) begin : g
    assign #(P,Q) b = a;
  end
endmodule
