package pm;
  typedef enum logic [1:0] { X0, X1, X2, X3 } e_t;
  typedef e_t [1:0] row_t;
  typedef e_t [0:2][1:0] mat_t;
endpackage
module top #(
  parameter pm::mat_t MAT = '{default: '{default: pm::X2}}
) (input logic [1:0] ri, output logic [1:0] ro);
  assign ro = ri;
endmodule
