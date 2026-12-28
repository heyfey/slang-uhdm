// task 848 grid B: place paramov, name \a.b
module sub #(parameter int \a.b = 1)(input logic a, output logic b);
  assign b = a & (\a.b == 3);
endmodule
module top(input logic i, output logic o);
  sub #(.\a.b (3)) u (.a(i), .b(o));
endmodule
