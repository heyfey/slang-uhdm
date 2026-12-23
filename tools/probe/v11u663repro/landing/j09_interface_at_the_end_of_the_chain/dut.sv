package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SR = '{b: 4'h1, a: 4'h2};
endpackage
interface ifc #(parameter bit [7:0] P = 8'h00);
  logic [7:0] v;
  assign v = P;
endinterface
module mid #(parameter bit [7:0] MV = 8'h11)(output logic [7:0] q);
  ifc #(.P(MV)) u ();
  assign q = u.v;
endmodule
module top(output logic [7:0] o [2]);
  mid #(.MV(pk::SV)) m0 (.q(o[0]));
  mid m1 (.q(o[1]));
endmodule
