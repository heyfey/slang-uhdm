typedef struct packed { logic b; } d_t;
module top #(parameter type T = d_t) (output logic o);
  T [3:0] x;
  assign x = '1;
endmodule
