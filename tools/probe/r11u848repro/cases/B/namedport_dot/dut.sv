// task 848 grid B: place namedport, name \a.b
module sub(input logic \a.b , output logic b);
  assign b = \a.b ;
endmodule
module top(input logic i, output logic o);
  sub u (.\a.b (i), .b(o));
endmodule
