module dut(input logic [2:0] a, output logic [2:0] o);
  localparam int W = 3;
  typedef struct packed { logic [W-1:0] f; } q_s;
  q_s x;
  assign x = q_s'(a);
  assign o = x;
endmodule
