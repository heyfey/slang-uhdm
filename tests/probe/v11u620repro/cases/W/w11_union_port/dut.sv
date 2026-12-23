package pk; typedef union packed { logic [1:0] a; bit [1:0] b; } u_t; endpackage
module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::u_t)) u (.i(i[1:0]), .o(o));
endmodule
