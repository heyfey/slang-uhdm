// task 848 grid A: kind hier, escaped name \a::b
module sub(input logic a, output logic b);
  logic \a::b ;
  assign \a::b = a;
  assign b = \a::b ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\a::b ;
endmodule
