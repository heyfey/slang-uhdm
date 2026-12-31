module sub(output [15:0] o);
  parameter [15:0] P = "ab";
  assign o = P;
endmodule
module top(output [15:0] o);
  sub #(.P("cd")) u(o);
endmodule
