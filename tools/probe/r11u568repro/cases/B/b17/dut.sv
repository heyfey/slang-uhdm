package pk;
  parameter P = 4'hA;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{default: P};
endpackage
module dut (output logic [6:0] o);
  assign o = pk::V;
endmodule
