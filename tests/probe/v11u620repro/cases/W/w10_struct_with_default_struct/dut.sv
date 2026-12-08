package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef struct packed { logic [3:0] w; } z_t; endpackage
module kid #(parameter type T = pk::z_t) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
