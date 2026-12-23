package p;
  localparam int W = 3;
  typedef enum logic [W-1:0] { Q_HIGH = 3'b011, Q_LOW = 3'b100 } q_e;
endpackage
module dut import p::*; (input logic [2:0] a, output logic [2:0] o);
  q_e x;
  assign x = q_e'(a);
  assign o = x;
endmodule
