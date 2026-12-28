// task 848 grid A: kind module, escaped name \-x
module \-x (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \-x u (.a(i), .b(o));
endmodule
