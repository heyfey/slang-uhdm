module m(output [7:0] o);
  parameter [2:0] X = 'd0;
endmodule
module top(output [7:0] o);
  m #(.X('d1)) u(o);
endmodule
