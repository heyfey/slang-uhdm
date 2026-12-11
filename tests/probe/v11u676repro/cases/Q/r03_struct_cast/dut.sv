module top (output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; logic [1:0] c; } e_t;
  localparam e_t EA = e_t'(6'b010011);
  assign o = EA[3:0];
endmodule
