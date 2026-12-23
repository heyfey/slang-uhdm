module top(output bit [3:0] o);
  bit [3:0] m [0:3];
  assign m = '{default: '1};
  assign o = m[0];
endmodule
