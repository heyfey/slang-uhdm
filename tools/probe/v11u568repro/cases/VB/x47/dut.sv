package pk;
  parameter P = 3'h5;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{a: 4'd1, c: P};
endpackage
module dut #(parameter pk::s_t Q = pk::V) (output logic [6:0] o);
  assign o = Q;
endmodule
