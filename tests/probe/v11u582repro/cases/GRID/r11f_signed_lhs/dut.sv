module top (output logic [31:0] q);
  localparam real P = 3.5;
  logic signed [7:0] a;
  assign a = P;
  assign q = a;
endmodule
