module dut(input logic [31:0] a, output logic [31:0] o);
  typedef enum { Q_HIGH = 3, Q_LOW = 4 } q_e;
  q_e x;
  assign x = q_e'(a);
  assign o = x;
endmodule
