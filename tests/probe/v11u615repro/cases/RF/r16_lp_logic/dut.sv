package pk;
  parameter PU = 'd5;
  parameter int PT = 5;
  typedef enum logic [2:0] {E0, E1} e_t;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } s_t;
endpackage
module child #(parameter W = 4'h4) ();
endmodule
module top;
  localparam logic [2:0] P = 3'd5;
  child #(.W(P)) u();
endmodule
