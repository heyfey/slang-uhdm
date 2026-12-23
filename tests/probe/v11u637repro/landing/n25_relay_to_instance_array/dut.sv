module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module mid #(parameter type MT = logic) (input MT [1:0] i, output MT [1:0] o);
  leaf #(.T(MT)) u [1:0] (.i(i), .o(o));
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  mid #(.MT(s_t)) m (.i(i), .o(o));
endmodule
