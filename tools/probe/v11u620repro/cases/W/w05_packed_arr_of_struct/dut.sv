package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef s_t [1:0] sa_t; endpackage
module kid #(parameter type T = logic) (input logic [3:0] i, output logic o);
  T r;
  assign r = {2{i[2:0]}};
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::sa_t)) u (.i(i), .o(o));
endmodule
