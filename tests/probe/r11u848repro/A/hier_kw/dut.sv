// task 848 grid A: kind hier, escaped name \int
module sub(input logic a, output logic b);
  logic \int ;
  assign \int = a;
  assign b = \int ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\int ;
endmodule
