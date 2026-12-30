module top(input int x, output int z);
  if (1) begin : g
    assign z = x matches 5 ? 0 : 2;
  end
endmodule
