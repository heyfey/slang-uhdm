module top;
  localparam R = 7;
  defparam u.P = R;
  sub u();
endmodule

module sub;
  parameter [63:0] P = 64'h0;
endmodule
