module mB_bp (input logic [P:0] a, output logic [7:0] o);
  parameter P = 3'b101;
  assign o = 8'(a);
endmodule
