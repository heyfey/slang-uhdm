package up;
  typedef logic [7:0] b_t;
  typedef b_t w_t;
  parameter w_t PA = 8'h5;
  localparam w_t LB = 8'h6;
  parameter b_t PC = 8'h7;
endpackage
module child #(parameter int W = 1) (input logic [W-1:0] d, output logic [W-1:0] q);
  import up::PA;
  assign q = d ^ PA[W-1:0];
endmodule
module mid (input logic [7:0] d, output logic [7:0] q);
  import up::*;
  logic [7:0] t;
  child #(.W(8)) c0 (.d(d), .q(t));
  assign q = t + LB;
endmodule
module top (input logic [7:0] d, output logic [7:0] q0, output logic [7:0] q1);
  import up::*;
  mid m0 (.d(d), .q(q0));
  mid m1 (.d(d + PA), .q(q1));
endmodule
