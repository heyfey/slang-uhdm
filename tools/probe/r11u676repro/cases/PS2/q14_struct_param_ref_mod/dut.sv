module top (output logic [3:0] o);
  typedef struct packed { logic a; logic b; logic [3:0] c; } e_t;
  localparam logic [5:0] B = 6'b010011;
  localparam e_t EA = B;
  assign o = EA[3:0];
endmodule
