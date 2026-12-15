package o2;
  parameter int OW = 3;
endpackage
package cfg;
  parameter int W = 4;
  localparam int LW = 4;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter bit [W-1:0] PR = 4'd5;
  parameter s_t M = '{a: PR, b: PR};
  parameter s_t M2 = '{a: 4'd2, b: PR};
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
