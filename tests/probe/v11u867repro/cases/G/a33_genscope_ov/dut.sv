module sub(output [15:0] o);
  parameter [15:0] P = "ab";
  if (1) begin : g
    assign o = P;
  end
endmodule
module top(output [15:0] o);
  sub #(.P("cd")) u(o);
endmodule
