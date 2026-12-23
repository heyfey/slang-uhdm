package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module mid(output logic [23:0] q);
  ch #(.RV(pk::SV)) c [2:0] (.q(q));
endmodule
module top(output logic [23:0] o [2]);
  mid m0 (.q(o[0]));
  mid m1 (.q(o[1]));
endmodule
