module top(output [31:0] o);
  string s = "hi";
  assign o = s.len();
endmodule
