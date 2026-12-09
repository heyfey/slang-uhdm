module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [5:0] i, output logic [5:0] o, output logic [2:0] k);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; in_t b; } s_t;
  in_t loc;
  assign loc = i[2:0];
  assign k = loc;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
