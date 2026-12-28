// task 848 grid B: place paramov, name \abc
module sub #(parameter int \abc = 1)(input logic a, output logic b);
  assign b = a & (\abc == 3);
endmodule
module top(input logic i, output logic o);
  sub #(.\abc (3)) u (.a(i), .b(o));
endmodule
