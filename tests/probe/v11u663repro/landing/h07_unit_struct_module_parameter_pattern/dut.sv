typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module top #(parameter s_t TS = '{a: 4'h3, b: 4'hC})(output logic [7:0] o [2]);
  localparam s_t LS = '{b: 4'h1, a: 4'h2};
  ch #(.RV(TS)) c0 (.q(o[0]));
  ch #(.RV(LS)) c1 (.q(o[1]));
endmodule
