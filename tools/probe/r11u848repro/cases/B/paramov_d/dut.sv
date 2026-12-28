// task 848 grid B: place paramov, name \9num
module sub #(parameter int \9num = 1)(input logic a, output logic b);
  assign b = a & (\9num == 3);
endmodule
module top(input logic i, output logic o);
  sub #(.\9num (3)) u (.a(i), .b(o));
endmodule
