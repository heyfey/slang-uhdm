module top (output logic [31:0] q);
  localparam int P = 3;
  logic [3:0] a, b;
  assign {a, b} = P;
  assign q = {a, b};
endmodule
