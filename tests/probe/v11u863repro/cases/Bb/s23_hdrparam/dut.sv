module mB_bh #(parameter P = 3'b101) (input logic [P:0] a, output logic [7:0] o);
  logic [P:0] q;
  assign o = 8'(a);
endmodule
