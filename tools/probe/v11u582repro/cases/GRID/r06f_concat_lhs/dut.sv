module top (output logic [31:0] q);
  localparam real P = 3.5;
  logic [3:0] a, b;
  assign {a, b} = P;
  assign q = {a, b};
endmodule
