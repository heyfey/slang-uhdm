package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module m #(parameter type T = struct packed { logic a; logic b; }) (output logic o);
  typedef struct packed { logic x; T [1:0] f; } r_t;
  r_t v;
  assign v = '0;
  assign o = v.x;
endmodule
module dut (output logic o);
  m  u (.o);
endmodule
