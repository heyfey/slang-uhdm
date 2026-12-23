package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  always_comb begin
    T v;
    v = i;
    o = ^v;
  end
endmodule
module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
