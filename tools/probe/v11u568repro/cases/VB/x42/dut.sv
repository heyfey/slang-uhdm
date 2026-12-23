package pk;
  parameter logic [2:0] P = 3'sh5;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{a: 4'd1, c: P};
endpackage
module dut (output logic [3+2:0] o);
  assign o = pk::V;
endmodule
