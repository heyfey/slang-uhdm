module dut(input logic [2:0] a, output logic [2:0] o);
  localparam int W = 3;
  typedef logic [W-1:0] b_t;
  typedef enum b_t { Q_HIGH = 3'b011, Q_LOW = 3'b100 } q_e;
  q_e x;
  assign x = q_e'(a);
  assign o = x;
endmodule
