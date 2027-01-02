module top(input a, output b);
  parameter P = 2;
  if (1) begin : g
    not #(P+1) n (b, a);
  end
endmodule
