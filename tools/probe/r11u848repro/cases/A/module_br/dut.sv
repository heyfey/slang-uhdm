// task 848 grid A: kind module, escaped name \a[0]
module \a[0] (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \a[0] u (.a(i), .b(o));
endmodule
