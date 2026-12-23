module twice(a, b, a);
  input [3:0] a;
  output [3:0] b;
  assign b = a;
endmodule
module thrice(a, a, a, b);
  input a;
  output b;
  assign b = a;
endmodule
module adjacent(b, a, a);
  input a;
  output b;
  assign b = a;
endmodule
module top(input [3:0] v, input i, output [3:0] o0, output o1, output o2, output [3:0] o3);
  twice    u0(v, o0, v);
  thrice   u1(i, i, i, o1);
  adjacent u2(o2, i, i);
  twice    u3(.a(v), .b(o3));
endmodule
