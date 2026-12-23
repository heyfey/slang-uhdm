interface ifc; typedef struct packed { logic [1:0] x; logic y; } s_t; logic z; endinterface

module kid #(parameter type T = logic) (input T i, output logic o);
  T r;
  assign r = i;
  assign o = ^r;
endmodule

module mid (ifc p, input logic [3:0] i, output logic o);
  typedef p.s_t s_t;
  kid #(.T(s_t)) u (.i(i), .o(o));
endmodule
module dut (input logic [3:0] i, output logic o);
  ifc f();
  mid m (.p(f), .i(i), .o(o));
endmodule
