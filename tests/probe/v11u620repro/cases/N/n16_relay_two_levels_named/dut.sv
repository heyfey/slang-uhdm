package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module mid2 #(parameter type T = logic) (input T i, output logic o);
  kid #(.T(T)) k (.i(i), .o(o));
endmodule
module mid #(parameter type T = logic) (input T i, output logic o);
  mid2 #(.T(T)) m (.i(i), .o(o));
endmodule
module dut (input logic [3:0] i, output logic o);
  mid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
