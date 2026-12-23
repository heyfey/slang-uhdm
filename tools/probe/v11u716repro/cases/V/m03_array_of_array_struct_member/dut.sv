package pm;
  typedef enum logic [1:0] { X0, X1, X2, X3 } e_t;
  typedef e_t [1:0] row_t;
  typedef row_t [0:2] mat_t;
  typedef e_t [0:2][1:0] mat2_t;
  typedef struct packed { row_t r; logic [3:0] n; } s_t;
endpackage
module top #(
  parameter pm::row_t ROW = '{pm::X3, pm::X1},
  parameter pm::mat_t MAT = '{default: '{default: pm::X2}},
  parameter pm::mat2_t MAT2 = '{'{pm::X1, pm::X0}, '{pm::X2, pm::X3}, '{pm::X0, pm::X0}},
  parameter pm::s_t S = '{r: '{pm::X1, pm::X2}, n: 4'd9}
) (input pm::row_t ri, output pm::row_t ro, output logic [3:0] n);
  assign ro = (MAT[1][0] == pm::X2 && MAT2[0][1] == pm::X1) ? ROW : ri;
  assign n = S.n ^ {S.r[1], S.r[0]};
endmodule
