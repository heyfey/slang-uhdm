package pk; typedef struct packed { logic [1:0] x; logic y; } s_t; typedef logic [3:0] d_t; endpackage

module kid #(parameter type T = logic) (input T i, output logic o);
  case (1)
    1: begin : g
      T r;
      assign r = i;
      assign o = ^r;
    end
  endcase
endmodule
module dut (input logic [3:0] i, output logic o);
  kid #(.T(pk::s_t)) u (.i(i), .o(o));
endmodule
