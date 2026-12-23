module two_in_a_row(a, , , b);
  input a;
  output b;
  assign b = a;
endmodule
module last_slot(a, b, );
  input a;
  output b;
  assign b = a;
endmodule
module after_output(a, b, , c);
  input a;
  output b;
  input c;
  assign b = a & c;
endmodule
module after_inout(io, , a, y);
  inout io;
  input [3:0] a;
  output [3:0] y;
  assign y = a;
endmodule
module top(input i, input [3:0] v, inout w, output o0, output o1, output o2, output [3:0] o3);
  two_in_a_row u0(i, , , o0);
  last_slot    u1(i, o1, );
  after_output u2(i, o2, , i);
  after_inout  u3(w, , v, o3);
endmodule
