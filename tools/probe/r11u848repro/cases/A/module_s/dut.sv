// task 848 grid A: kind module, escaped name \$10
module \$10 (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \$10 u (.a(i), .b(o));
endmodule
