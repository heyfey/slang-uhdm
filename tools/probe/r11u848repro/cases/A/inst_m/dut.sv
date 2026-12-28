// task 848 grid A: kind inst, escaped name \-x
module sub(input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  sub \-x (.a(i), .b(o));
endmodule
