// task 848 grid A: kind inst, escaped name \a[0]
module sub(input logic a, output logic b);
  assign b = a;
endmodule
module top(input logic i, output logic o);
  sub \a[0] (.a(i), .b(o));
endmodule
