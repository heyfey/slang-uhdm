module top(output logic [3:0] o);
  localparam enum logic [1:0] {LM0, LM1} [1:0] LPV = '0;
  assign o = LPV;
endmodule
