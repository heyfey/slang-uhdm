// task 848 grid B: place lowconn, name \abc
module sub(input logic a, output logic b);
  logic w;
  assign w = a;
  assign b = w;
endmodule
module top(input logic i, output logic o);
  wire \abc ;
  assign \abc = i;
  sub u (.a(\abc ), .b(o));
endmodule
