// task 848 grid B: place defparam, name \abc
module sub #(parameter int P = 1)(input logic a, output logic b);
  assign b = a & (P == 2);
endmodule
module top(input logic i, output logic o);
  sub \abc (.a(i), .b(o));
  defparam \abc .P = 2;
endmodule
