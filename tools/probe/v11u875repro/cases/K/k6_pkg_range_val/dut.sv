package pk;
  parameter int N = 8;
endpackage

module sub(input [7:0] a, output o);
  assign o = a[0];
endmodule

module top import pk::*; #(parameter logic [N-1:0] P = 8'd5)(output o);
  sub u(.a(P), .o(o));
endmodule
