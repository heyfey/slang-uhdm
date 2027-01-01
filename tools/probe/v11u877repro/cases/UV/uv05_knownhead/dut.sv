module known(input logic a);
  sub u(.a(a));
endmodule
module top(input logic a, output logic o1);
  known k(.a(a));
  assign o1 = k.u.s;
endmodule
