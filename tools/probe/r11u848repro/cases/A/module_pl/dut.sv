// task 848 grid A: kind module, escaped name \abc
module \abc (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \abc u (.a(i), .b(o));
endmodule
