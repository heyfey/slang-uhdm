// task 848 grid B: place defparam, name \a.b
module sub #(parameter int P = 1)(input logic a, output logic b);
  assign b = a & (P == 2);
endmodule
module top(input logic i, output logic o);
  sub \a.b (.a(i), .b(o));
  defparam \a.b .P = 2;
endmodule
