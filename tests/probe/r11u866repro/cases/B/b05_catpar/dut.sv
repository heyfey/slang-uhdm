// a concatenation of literals and parameters (YosysTests issue_00628)
module top(input logic a);
  localparam [6:0] KEEP = 7'b1110001;
  foo #(.W({1'b0, KEEP, KEEP, 1'b0})) u1(.x(a));
endmodule
