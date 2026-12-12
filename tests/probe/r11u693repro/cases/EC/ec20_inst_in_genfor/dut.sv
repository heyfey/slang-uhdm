module m(input logic [2:0] a, output logic [2:0] o);
  localparam int W = 3;
  typedef enum logic [W-1:0] { Q_HIGH = 3'b011, Q_LOW = 3'b100 } q_e;
  q_e x;
  assign x = q_e'(a);
  assign o = x;
endmodule
module dut(input logic [2:0] a, output logic [8:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    m u(.a(a), .o(o[k*3+:3]));
  end
endmodule
