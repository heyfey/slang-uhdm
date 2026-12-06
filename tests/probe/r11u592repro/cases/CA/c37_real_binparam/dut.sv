module top (output logic [31:0] q);
  localparam logic [7:0] P = 8'b11;
  real a;
  assign a = P;
  assign q = 0;
endmodule
