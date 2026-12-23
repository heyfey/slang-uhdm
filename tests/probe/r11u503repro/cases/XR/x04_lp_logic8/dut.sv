module top(output logic [7:0] o);
  localparam logic [7:0] L = 8'hA5 ^ 8'h0F;
  assign o = L;
endmodule
