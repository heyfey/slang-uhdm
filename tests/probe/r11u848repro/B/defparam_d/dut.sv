// task 848 grid B: place defparam, name \9num
module sub #(parameter int P = 1)(input logic a, output logic b);
  assign b = a & (P == 2);
endmodule
module top(input logic i, output logic o);
  sub \9num (.a(i), .b(o));
  defparam \9num .P = 2;
endmodule
