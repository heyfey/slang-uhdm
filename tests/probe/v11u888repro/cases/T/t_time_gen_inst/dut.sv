module c;
  time x = 3;
endmodule
module t;
  if (1) begin : g
    c u();
  end
endmodule
