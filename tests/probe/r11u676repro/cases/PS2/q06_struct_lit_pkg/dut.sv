package hp;
  typedef struct packed { logic a; logic b; logic [3:0] c; } e_t;
  parameter e_t EA = 6'b010011;
endpackage
module top import hp::*; (output logic [3:0] o);
  assign o = EA[3:0];
endmodule
