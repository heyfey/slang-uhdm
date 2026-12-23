`define SP(OP) ((s == "(") ? NO``OP : 0)
module top(output int y);
  localparam int NOEEEEE = 2;
  string s;
  initial s = "(";
  always_comb y = `SP(EEEEE);
endmodule
