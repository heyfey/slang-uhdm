// task 848 grid A: kind module, escaped name \int
module \int (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \int u (.a(i), .b(o));
endmodule
