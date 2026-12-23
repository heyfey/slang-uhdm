package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SR = '{b: 4'h1, a: 4'h2};
endpackage
module ch #(parameter logic [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module c2 #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module mid #(parameter bit [7:0] MV = 8'h11)(output logic [7:0] q);
  ch #(.RV(MV)) c (.q(q));
endmodule
module mid2 #(parameter logic [7:0] MV = 8'h11)(output logic [7:0] q);
  c2 #(.RV(MV)) c (.q(q));
endmodule
module top(output logic [7:0] o [2]);
  mid #(.MV(pk::SV)) m0 (.q(o[0]));
  mid2 #(.MV(pk::SV)) m1 (.q(o[1]));
endmodule
