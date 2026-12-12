module dut(input logic [2:0] a, output logic [2:0] o);
  localparam W = 'h3;
  typedef enum logic [W-'d1:0] { Q_HIGH = 3'b011, Q_LOW = 3'b100 } q_e;
  q_e x;
  assign x = q_e'(a);
  assign o = x;
endmodule
