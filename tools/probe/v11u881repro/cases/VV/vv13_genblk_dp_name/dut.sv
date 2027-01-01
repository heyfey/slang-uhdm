module sub;
  parameter P = 1;
endmodule

module top;
  parameter C = 10;
  if (1) begin : g
    sub s();
    defparam s.P = C;
  end
endmodule
