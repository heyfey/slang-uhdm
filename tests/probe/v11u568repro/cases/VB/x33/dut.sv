package pa;
  parameter P = 3'h5;
  typedef struct packed { logic [3:0] a; logic [2:0] c; } s_t;
  parameter s_t V = '{a: 4'd1, c: P};
endpackage
package pb;
  parameter P = 2'b10;
  typedef struct packed { logic [3:0] a; logic [1:0] c; } s_t;
  parameter s_t V = '{a: 4'd2, c: P};
endpackage
module dut (output logic [6:0] o, output logic [5:0] q);
  assign o = pa::V;
  assign q = pb::V;
endmodule
