// task 848 grid A: kind module, escaped name \a::b
module \a::b (input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  \a::b u (.a(i), .b(o));
endmodule
