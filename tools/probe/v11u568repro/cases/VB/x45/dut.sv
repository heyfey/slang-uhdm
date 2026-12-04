package pk;
  parameter P = 64'hFFFF_FFFF_FFFF_FFFF;
  typedef struct packed { logic [3:0] a; logic [63:0] c; } s_t;
  parameter s_t V = '{a: 4'd1, c: P};
endpackage
module dut (output logic [3+63:0] o);
  assign o = pk::V;
endmodule
