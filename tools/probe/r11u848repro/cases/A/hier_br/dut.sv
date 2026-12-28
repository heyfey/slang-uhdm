// task 848 grid A: kind hier, escaped name \a[0]
module sub(input logic a, output logic b);
  logic \a[0] ;
  assign \a[0] = a;
  assign b = \a[0] ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\a[0] ;
endmodule
