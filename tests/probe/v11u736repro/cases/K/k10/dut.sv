package o2;
  parameter int OW = 3;
endpackage
package cfg;
  parameter int W = 4;
  localparam int LW = 4;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter bit [W-1:0] PR = 4'd5;
  typedef struct packed { logic v; s_t in; } n_t;
  parameter n_t M = '{v: 1'b1, in: '{a: PR, b: 4'd1}};
endpackage
module top(output logic o);
  assign o = 1'b0;
endmodule
