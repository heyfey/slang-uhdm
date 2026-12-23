module dut(input logic [2:0] a, output logic [5:0] o);
  localparam int W = 3;
  typedef enum logic [W-1:0] { Q_HIGH = 3'b011, Q_LOW = 3'b100 } q_e;
  assign o = {q_e'(a), q_e'(~a)};
endmodule
