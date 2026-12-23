package pc;
  typedef enum logic [1:0] { DIS, PAR } u_t;
  typedef u_t [0:1][0:1] tab_t;
  typedef struct packed { tab_t U; } impl_t;
  typedef struct packed { tab_t V; logic [3:0] k; } other_t;
  typedef struct packed { impl_t in; logic flag; } outer_t;
  localparam impl_t DEF = '{U: '{'{default: PAR}, '{default: DIS}}};
  localparam other_t OTH = '{V: '{'{default: DIS}, '{default: PAR}}, k: 4'h7};
  localparam outer_t OUT = '{in: '{U: '{'{default: PAR}, '{default: PAR}}}, flag: 1'b1};
endpackage
module two_params import pc::*; (output logic [7:0] o, o2);
  localparam impl_t P = DEF;
  localparam impl_t Q = DEF;
  assign o = P.U;
  assign o2 = Q.U;
endmodule
module with_var import pc::*; (input logic [7:0] d, output logic [7:0] o);
  localparam impl_t P = DEF;
  impl_t v;
  assign v = d;
  assign o = v.U ^ P.U;
endmodule
module header #(parameter pc::impl_t H = pc::DEF, parameter pc::other_t G = pc::OTH) (output logic [7:0] o, output logic [11:0] o2);
  assign o = H.U;
  assign o2 = G;
endmodule
module nested (output logic [8:0] o);
  localparam pc::outer_t N = pc::OUT;
  assign o = N;
endmodule
module top (output logic [7:0] a, a2, b, c, output logic [11:0] c2, output logic [8:0] d, input logic [7:0] x);
  two_params u0 (.o(a), .o2(a2));
  with_var u1 (.d(x), .o(b));
  header u2 (.o(c), .o2(c2));
  nested u3 (.o(d));
endmodule
