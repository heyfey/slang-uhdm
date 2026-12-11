package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SR = '{b: 4'h1, a: 4'h2};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module mid #(parameter bit [7:0] MV = 8'h11)(output logic [7:0] q [3]);
  ch #(.RV(MV | 8'h01)) c0 (.q(q[0]));
  ch #(.RV(~MV)) c1 (.q(q[1]));
  ch #(.RV(MV[7:0])) c2 (.q(q[2]));
endmodule
module top(output logic [7:0] o [3]);
  mid #(.MV(pk::SV)) m0 (.q(o));
endmodule
