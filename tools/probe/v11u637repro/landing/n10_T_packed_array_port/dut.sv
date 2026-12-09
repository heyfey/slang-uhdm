module leaf #(parameter type T = logic) (input T [1:0] i, output T [1:0] o);
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
