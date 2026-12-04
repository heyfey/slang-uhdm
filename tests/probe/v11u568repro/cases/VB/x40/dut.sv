package pk;
  parameter P = 3'h5;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{a: {1'b0, P}, c: P};
endpackage
module dut (output logic [3+2:0] o);
  assign o = pk::V;
endmodule
