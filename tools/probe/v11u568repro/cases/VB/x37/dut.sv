package pk;
  parameter P = "A";
  typedef struct packed { logic [3:0] a; logic [7:0] c; } s_t;
  parameter s_t V = '{a: 4'd1, c: P};
endpackage
module dut (output logic [3+7:0] o);
  assign o = pk::V;
endmodule
