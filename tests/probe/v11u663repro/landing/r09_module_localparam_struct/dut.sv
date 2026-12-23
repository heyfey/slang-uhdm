package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 4'hC};
  parameter s_t SR = '{b: 4'h1, a: 4'h2};
  parameter s_t SD = '{default: 4'h7};
  parameter s_t SU = '{a: 'h3, b: 'd12};
  typedef struct packed { s_t x; logic [7:0] y; } n_t;
  parameter n_t SN = '{x: '{a: 4'h1, b: 4'h2}, y: 8'h34};
endpackage
module ch #(parameter bit [7:0] RV = '0)(output logic [7:0] q);
  assign q = RV;
endmodule
module top(output logic [7:0] o [1]);
  localparam pk::s_t LS = '{a: 4'h9, b: 4'h6};
  ch #(.RV(LS)) c0 (.q(o[0]));
endmodule
