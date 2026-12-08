class c; typedef struct packed { logic [1:0] x; logic y; } s_t; endclass

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(c::s_t)) u (.i(i), .o(o));
endmodule
