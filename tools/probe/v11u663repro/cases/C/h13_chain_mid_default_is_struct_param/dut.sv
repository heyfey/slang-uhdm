package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module mid #(parameter bit [7:0] MV = pk::SV)(output logic [7:0] q);
  ch #(.RV(MV)) c (.q(q));
endmodule
module top(output logic [7:0] o [2]);
  mid m0 (.q(o[0]));
  mid #(.MV(8'h22)) m1 (.q(o[1]));
endmodule
