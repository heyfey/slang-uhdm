// task 848 grid B: place namedport, name \9num
module sub(input logic \9num , output logic b);
  assign b = \9num ;
endmodule
module top(input logic i, output logic o);
  sub u (.\9num (i), .b(o));
endmodule
