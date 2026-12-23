module leaf #(parameter type T = logic) (input T i [2], output T o);
  assign o = i[0];
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  s_t arr [2];
  assign arr[0] = i;
  assign arr[1] = i;
  leaf #(.T(s_t)) u (.i(arr), .o(o));
endmodule
