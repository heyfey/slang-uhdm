package pk;
  parameter int N = 8;
endpackage

module sub(input [7:0] a, output o);
  assign o = a[0];
endmodule

module m import pk::*; #(parameter logic [N-1:0] P = '0)(output o);
  sub u(.a(P), .o(o));
endmodule

module top(output o);
  m i(.o(o));
endmodule
