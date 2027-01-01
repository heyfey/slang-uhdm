module top;
  localparam R = 7;
  defparam u.P = R;
  sub u();
endmodule

module sub;
  parameter [7:0] P = 8'h0;
endmodule
