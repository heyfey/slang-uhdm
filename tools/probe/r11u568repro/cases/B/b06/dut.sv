package pk;
  parameter P = 3'h0;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{a: 4'd1, c: P, default: '0};
endpackage
module dut (output logic [6:0] o);
  assign o = pk::V;
endmodule
