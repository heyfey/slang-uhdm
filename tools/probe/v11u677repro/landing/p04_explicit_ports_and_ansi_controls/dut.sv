module expl(.x(a), , .y(b));
  input a;
  output b;
  assign b = a;
endmodule
module cat({a, c}, , b);
  input a, c;
  output b;
  assign b = a & c;
endmodule
module ansi(input a, output b);
  assign b = a;
endmodule
module plain(a, b);
  input a;
  output b;
  assign b = a;
endmodule
module top(input i, input j, output o0, output o1, output o2, output o3);
  expl  u0(i, , o0);
  cat   u1({i, j}, , o1);
  ansi  u2(i, o2);
  plain u3(i, o3);
endmodule
