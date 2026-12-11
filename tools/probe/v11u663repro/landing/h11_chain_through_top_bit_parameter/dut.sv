package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module top #(parameter bit [7:0] TP = pk::SV)(output logic [7:0] o [2]);
  localparam bit [7:0] LP = pk::SV;
  ch #(.RV(TP)) c0 (.q(o[0]));
  ch #(.RV(LP)) c1 (.q(o[1]));
endmodule
