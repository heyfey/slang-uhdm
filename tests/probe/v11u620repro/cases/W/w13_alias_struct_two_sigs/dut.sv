package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef s_t a_t; endpackage
module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  T q;
  assign r = i;
  assign q = r;
  assign o = ^q;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::a_t)) u (.i(i), .o(o));
endmodule
