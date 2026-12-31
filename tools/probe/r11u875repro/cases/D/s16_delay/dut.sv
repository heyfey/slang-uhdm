module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  assign #P o = v[0];
endmodule
