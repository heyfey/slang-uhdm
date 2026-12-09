module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic x; logic y; } in_t;
  typedef struct packed { in_t [1:0] a; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
