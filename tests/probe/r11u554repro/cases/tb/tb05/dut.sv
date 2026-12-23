// a typedef bound reads an integer parameter; the typedef types a struct member
module dut #(parameter int unsigned W = 12) (output logic [31:0] n);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } e_t;
  localparam int unsigned NB = $bits(e_t);
  assign n = NB;
endmodule
