// task 848 grid A: kind inst, escaped name \9num
module sub(input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  sub \9num (.a(i), .b(o));
endmodule
