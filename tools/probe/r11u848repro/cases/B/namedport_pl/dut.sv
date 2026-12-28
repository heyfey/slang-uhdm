// task 848 grid B: place namedport, name \abc
module sub(input logic \abc , output logic b);
  assign b = \abc ;
endmodule
module top(input logic i, output logic o);
  sub u (.\abc (i), .b(o));
endmodule
