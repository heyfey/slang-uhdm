package q;
  typedef struct packed { logic [3:0] a; logic [1:0] b; logic c; } e_t;
  localparam e_t Z = '{a: 4'h3, b: 2'b10, c: 1'b0};
  localparam e_t F = '{a: 4'hF, b: 2'b01, c: 1'b1};
  parameter e_t ARR [2:0] = '{default: Z};
endpackage
module sub import q::*; #(
  parameter int W = 3,
  parameter e_t T [W-1:0] = '{default: F},
  parameter e_t U [0:1] = '{0: Z, default: F}
) (input logic [6:0] i, output logic [6:0] o);
  localparam e_t L [1:0] = '{1: '{a: 4'h1, b: 2'b11, c: 1'b0}, default: Z};
  assign o = i ^ {T[0].a, T[1].b, U[1].c} ^ L[1] ^ ARR[2];
endmodule
module y01(input logic [6:0] i, output logic [6:0] o0, o1);
  sub u0 (.i(i), .o(o0));
  sub #(.W(2), .T('{default: q::Z})) u1 (.i(i), .o(o1));
endmodule
