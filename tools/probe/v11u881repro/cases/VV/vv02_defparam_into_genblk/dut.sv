module sub;
  parameter P = 1;
endmodule

module top;
  defparam g.s.P = 5;
  if (1) begin : g
    sub s();
  end
endmodule
