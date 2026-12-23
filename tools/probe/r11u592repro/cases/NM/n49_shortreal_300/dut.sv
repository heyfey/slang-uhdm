module top (output logic [31:0] q);
  localparam shortreal P = 300.0;
  wire [7:0] n = P;
  assign q = n;
endmodule
