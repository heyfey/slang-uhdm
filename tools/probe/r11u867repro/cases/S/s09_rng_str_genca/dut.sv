module top(output [23:0] o);
  parameter [23:0] P = "abc";
  if (1) begin : g
    assign o = P;
  end
endmodule
