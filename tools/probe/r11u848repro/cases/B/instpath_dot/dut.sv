// task 848 grid B: place instpath, name \a.b
module sub(input logic a, output logic b);
  logic w;
  assign w = a;
  assign b = w;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub \a.b (.a(i), .b(o));
  assign o2 = \a.b .w;
endmodule
