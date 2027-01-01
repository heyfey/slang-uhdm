module sub;
  parameter P = "";
endmodule

module top;
  if (1) begin : g
    sub s();
    defparam s.P = 10;
  end
endmodule
