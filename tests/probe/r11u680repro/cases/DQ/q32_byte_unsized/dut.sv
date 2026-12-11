module top(output byte o);
  byte m [0:3];
  assign m = '{default: 5};
  assign o = m[0];
endmodule
