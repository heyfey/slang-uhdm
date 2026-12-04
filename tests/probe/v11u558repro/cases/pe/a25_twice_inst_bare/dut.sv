module sub(.X1(n), .X2(n[0]), o);
  input [1:0] n;
  output o;
  assign o = ^n;
endmodule
module top(input logic [1:0] p, input logic q, output logic o1, o2);
  sub u1(.X1(p), .X2(q), .o(o1));
  sub u2(.X1(p), .X2(q), .o(o2));
endmodule
