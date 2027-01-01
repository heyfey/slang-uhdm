module sub;
  parameter P = 1;
endmodule

module top;
  if (1) begin : g
    sub s();
    defparam s.P = 5;
  end
endmodule
