module leaf #(parameter type T = logic) (input T i, output T o);
  typedef struct packed { T d; logic v; } w_t;
  w_t q;
  assign q.d = i;
  assign q.v = 1'b1;
  assign o = q.d;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
