// task 848 grid B: place lowconn, name \9num
module sub(input logic a, output logic b);
  logic w;
  assign w = a;
  assign b = w;
endmodule
module top(input logic i, output logic o);
  wire \9num ;
  assign \9num = i;
  sub u (.a(\9num ), .b(o));
endmodule
