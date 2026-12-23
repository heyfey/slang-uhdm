module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module leaf2 #(parameter type T = logic) (input T i, output T o);
  assign o = ~i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o, output logic [3:0] p);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
  leaf2 #(.T(s_t)) v (.i(i), .o(p));
endmodule
