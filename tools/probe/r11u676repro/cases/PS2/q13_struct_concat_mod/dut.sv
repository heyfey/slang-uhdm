module top (output logic [3:0] o);
  typedef struct packed { logic a; logic b; logic [3:0] c; } e_t;
  localparam e_t EA = {2'b01, 4'd3};
  assign o = EA[3:0];
endmodule
