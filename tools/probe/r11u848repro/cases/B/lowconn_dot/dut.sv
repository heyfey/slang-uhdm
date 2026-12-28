// task 848 grid B: place lowconn, name \a.b
module sub(input logic a, output logic b);
  logic w;
  assign w = a;
  assign b = w;
endmodule
module top(input logic i, output logic o);
  wire \a.b ;
  assign \a.b = i;
  sub u (.a(\a.b ), .b(o));
endmodule
