package p; typedef union packed { logic [2:0] a; logic [2:0] b; } u_t; endpackage
module sub #(parameter type T = logic) (output logic o);
  T r;
  assign r = '0;
  assign o = ^r;
endmodule
module top (output logic o);
  sub #(.T(p::u_t)) u (.o(o));
endmodule
