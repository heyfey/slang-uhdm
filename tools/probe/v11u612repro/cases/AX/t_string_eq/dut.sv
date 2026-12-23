module top(output int o);
  localparam string S = "ab";
  localparam int P = (S == "ab") -> 1;
  assign o = P;
endmodule
