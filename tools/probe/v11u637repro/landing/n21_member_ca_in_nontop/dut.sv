module leaf #(parameter type T = logic) (input T i, output T o);
  assign o.a = i.a;
  assign o.b = i.b;
endmodule
module mid (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  mid m (.i(i), .o(o));
endmodule
