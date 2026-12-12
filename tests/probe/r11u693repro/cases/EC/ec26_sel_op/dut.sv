module dut(input logic [2:0] a, output logic [2:0] o);
  localparam int W = 3;
  typedef enum logic [W-1:0] { Q_HIGH = 3'b011, Q_LOW = 3'b100 } q_e;
  q_e x [1];
  assign x[0] = q_e'(a) ^ q_e'(~a);
  assign o = x[0];
endmodule
