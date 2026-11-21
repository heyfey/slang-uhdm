module top(output logic [79:0] o);
  localparam logic [79:0] A = 80'hF_0000_0000_0000_0000_FF;
  localparam logic [79:0] B = 80'h1_0000_0000_0000_0000_0F;
  assign o = A ^ B;
endmodule
