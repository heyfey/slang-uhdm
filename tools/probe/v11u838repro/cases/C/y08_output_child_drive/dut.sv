module sub(input logic a, output enum logic [1:0] {A, B} st);
  assign st = a ? B : A;
endmodule
module top(input logic a, output logic [1:0] o);
  sub u(.a(a), .st(o));
endmodule
