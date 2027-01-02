module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  if (1) begin : g
    not #(P,Q) n (b, a);
  end
endmodule
