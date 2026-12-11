module top (output logic [3:0] o);
  typedef struct packed { logic a; logic b; logic c; logic d; logic e; logic f; } e_t;
  typedef logic [5:0] v_t;
  localparam e_t EA = '{1'b0, 1'b1, 1'b0, 1'b0, 1'b1, 1'b1};
  assign o = EA[3:0];
endmodule
