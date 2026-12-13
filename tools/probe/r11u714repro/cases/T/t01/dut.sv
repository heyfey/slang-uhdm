module is #(parameter type entry_t = logic) (output logic [7:0] o);
  typedef struct packed { logic [3:0] st; entry_t [3:0] sbe; } fwd_t;
  fwd_t fwd;
  assign fwd = '0;
  assign o = fwd.st;
endmodule
module top(output logic [7:0] p);
  is #(.entry_t(logic [12:0])) u_is(.o(p));
endmodule
