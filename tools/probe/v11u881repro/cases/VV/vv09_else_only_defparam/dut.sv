module sub;
  parameter P = 1;
endmodule

module top;
  parameter W = 0;
  if (W == 1) begin : g_t
    sub s();
  end else begin : g_f
    sub s();
    defparam s.P = 5;
  end
endmodule
