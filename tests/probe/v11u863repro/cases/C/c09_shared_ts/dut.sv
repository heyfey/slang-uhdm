module tC9 (output logic [7:0] o);
  parameter P = 3'b101;
  logic [P:0] a, b, c;
  wire [P:0] w1, w2;
  assign o = 8'd0;
endmodule
