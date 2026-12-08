package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

program prg #(parameter type T = logic) (input T i);
  T r;
  initial r = i;
endprogram
module dut (input logic [3:0] i);
  prg #(.T(pk::d_t)) p (.i(i));
endmodule
