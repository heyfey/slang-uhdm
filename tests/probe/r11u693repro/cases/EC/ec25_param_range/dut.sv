module m #(parameter int W = 3) (input logic [W-1:0] a, output logic [W-1:0] o);
  typedef enum logic [W-1:0] { Q_HIGH = 3, Q_LOW = 4 } q_e;
  q_e x;
  assign x = q_e'(a);
  assign o = x;
endmodule
module dut(input logic [2:0] a, output logic [6:0] o);
  m #(.W(3)) u0(.a(a), .o(o[2:0]));
  m #(.W(4)) u1(.a({1'b0,a}), .o(o[6:3]));
endmodule
