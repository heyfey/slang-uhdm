// task 848 grid A: kind module, escaped name \9num
module \9num (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \9num u (.a(i), .b(o));
endmodule
