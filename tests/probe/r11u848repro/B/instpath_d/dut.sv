// task 848 grid B: place instpath, name \9num
module sub(input logic a, output logic b);
  logic w;
  assign w = a;
  assign b = w;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub \9num (.a(i), .b(o));
  assign o2 = \9num .w;
endmodule
