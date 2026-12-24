module top (output logic [31:0] o);
  initial o = $low(reg [2:0]);
endmodule
