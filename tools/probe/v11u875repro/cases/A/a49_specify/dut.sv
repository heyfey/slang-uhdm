module top(input w, output o);
  parameter [3:0] P = 8;
  assign o = w;
  specify
    (w => o) = P;
  endspecify
endmodule
