package p;
  localparam int W = 3;
  typedef enum logic [W-1:0] { Q_HIGH = 3'b011, Q_LOW = 3'b100 } q_e;
endpackage
module dut(input logic [2:0] a, output logic [2:0] o);
  p::q_e x;
  assign x = p::q_e'(a);
  assign o = x;
endmodule
