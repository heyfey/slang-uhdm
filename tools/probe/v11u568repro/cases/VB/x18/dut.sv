package pk;
  parameter P = 3'h5;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t W = '{a: 4'd3, c: P};
  parameter s_t V = '{a: 4'd1, c: P};
endpackage
module dut (output logic [$bits(pk::s_t)-1:0] o);
  assign o = pk::V;
endmodule
