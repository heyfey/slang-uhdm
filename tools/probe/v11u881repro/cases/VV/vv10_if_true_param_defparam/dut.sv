module sub;
  parameter P = 1;
endmodule

module top;
  parameter W = 0;
  if (W == 0) begin : g
    sub s();
    defparam s.P = 5;
  end
endmodule
