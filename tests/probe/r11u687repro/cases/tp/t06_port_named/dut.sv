typedef struct packed {logic a; logic b;} s_t;
module top #(parameter type T = s_t)
  (input T [1:0] i, output logic o);
  assign o = i[0].a;
endmodule
