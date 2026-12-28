// task 848 grid A: kind hier, escaped name \9num
module sub(input logic a, output logic b);
  logic \9num ;
  assign \9num = a;
  assign b = \9num ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\9num ;
endmodule
