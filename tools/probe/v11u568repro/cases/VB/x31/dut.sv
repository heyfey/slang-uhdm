package pk;
  parameter P = 3'h5;
  typedef struct packed { logic [2:0] c; } in_t;
  typedef struct packed { logic [3:0] a; in_t i; } s_t;
  parameter s_t V = '{a: 4'd1, i: '{c: P}};
endpackage
module dut (output logic [6:0] o);
  assign o = pk::V;
endmodule
