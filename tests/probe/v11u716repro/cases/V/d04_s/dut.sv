package pm;
  typedef enum logic [1:0] { X0, X1, X2, X3 } e_t;
  typedef e_t [1:0] row_t;
  typedef struct packed { row_t r; logic [3:0] n; } s_t;
endpackage
module top #(
  parameter pm::row_t ROW = '{pm::X3, pm::X1}
) (input logic [3:0] ri, output logic [3:0] ro);
  assign ro = ri;
endmodule
