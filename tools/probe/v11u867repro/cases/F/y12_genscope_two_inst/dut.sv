module sub(output [15:0] o);
  parameter [15:0] P = "ab";
  for (genvar i = 0; i < 2; i++) begin : g
    if (i == 0) begin : h
      assign o = P;
    end
  end
endmodule
module top(output [15:0] o1, o2);
  sub u1(o1);
  sub #(.P("xy")) u2(o2);
endmodule
