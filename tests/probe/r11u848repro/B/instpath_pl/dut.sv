// task 848 grid B: place instpath, name \abc
module sub(input logic a, output logic b);
  logic w;
  assign w = a;
  assign b = w;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub \abc (.a(i), .b(o));
  assign o2 = \abc .w;
endmodule
