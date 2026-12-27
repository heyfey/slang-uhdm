module c(o);
  output [1:0] o;
  bit [1:0] o;
  assign o = 2'd1;
endmodule
module top(output [1:0] w);
  c u(.o(w));
endmodule
