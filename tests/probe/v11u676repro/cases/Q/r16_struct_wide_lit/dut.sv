module top (output logic [7:0] o);
  typedef struct packed { logic [39:0] a; logic [39:0] b; logic [19:0] c; } e_t;
  localparam e_t EA = 100'h9_8765_4321_0fed_cba9_8765_4321;
  assign o = EA[71:64];
endmodule
