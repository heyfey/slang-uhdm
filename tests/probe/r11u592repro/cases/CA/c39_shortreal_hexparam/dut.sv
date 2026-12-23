module top (output logic [31:0] q);
  localparam logic [7:0] P = 8'h3;
  shortreal a;
  assign a = P;
  assign q = 0;
endmodule
