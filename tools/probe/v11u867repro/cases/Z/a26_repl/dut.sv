module top(output [15:0] o);
  parameter [15:0] P = {2{"a"}};
  assign o = P;
endmodule
