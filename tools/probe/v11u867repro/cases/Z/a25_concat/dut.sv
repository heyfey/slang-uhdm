module top(output [15:0] o);
  parameter [15:0] P = {"a", "b"};
  assign o = P;
endmodule
