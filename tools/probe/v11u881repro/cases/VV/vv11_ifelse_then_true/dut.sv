module sub;
  parameter P = 1;
endmodule

module top;
  parameter W = 1;
  if (W == 1) begin : g_t
    sub s();
    defparam s.P = 5;
  end else begin : g_f
    sub s();
  end
endmodule
