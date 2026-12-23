module leaf(wire a, wire [3:0] b, tri t);
endmodule
module mid(wire a, wire [3:0] b, tri t);
  leaf u (.a(a), .b(b), .t(t));
endmodule
module top(wire a, wire [3:0] b, tri t);
  mid m0 (.a(a), .b(b), .t(t));
  mid m1 (.a(a), .b(b), .t(t));
endmodule
