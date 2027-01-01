module sub;
  parameter P = "";
endmodule

module top;
  parameter W = 0;
  parameter C = 10;
  if (W == 1) begin : g_t
    sub s();
    defparam s.P = C;
  end else begin : g_f
    sub s();
    defparam s.P = C;
  end
endmodule
