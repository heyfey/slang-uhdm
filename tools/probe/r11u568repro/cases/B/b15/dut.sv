package pk;
  localparam logic [2:0] P = 3'h4;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{a: P, c: P};
endpackage
module dut (output logic [6:0] o);
  assign o = pk::V;
endmodule
