package pk;
  parameter P = 3'h5;
endpackage
package pk2;
  import pk::*;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{a: 4'd1, c: P};
endpackage
module dut (output logic [6:0] o);
  assign o = pk2::V;
endmodule
