package pa;
  parameter int W = 4;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter bit [W-1:0] PR = 4'd5;
  parameter s_t M = '{a: PR, b: 4'd1};
endpackage
package pb;
  parameter int W = 4;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter bit [W-1:0] PR = 4'd6;
  parameter s_t M = '{a: PR, b: 4'd2};
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
