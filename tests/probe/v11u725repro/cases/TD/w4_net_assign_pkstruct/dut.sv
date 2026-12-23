package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module c #(parameter type T = pk::s_t, parameter T X = '0) (input logic [7:0] i, output logic o);
  T v;
  assign v = i;
  assign o = ^X ^ ^v;
endmodule
module dut (input logic [7:0] i, output logic o);
  c u (.i(i), .o(o));
endmodule
