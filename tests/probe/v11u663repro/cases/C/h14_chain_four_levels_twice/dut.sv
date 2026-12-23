package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module mid #(parameter bit [7:0] MV = 8'h11)(output logic [7:0] q);
  ch #(.RV(MV)) c (.q(q));
endmodule
module up #(parameter bit [7:0] UV = 8'h44)(output logic [7:0] q);
  mid #(.MV(UV)) m (.q(q));
endmodule
module top(output logic [7:0] o [2]);
  up #(.UV(pk::SV)) u0 (.q(o[0]));
  up #(.UV(pk::SV)) u1 (.q(o[1]));
endmodule
