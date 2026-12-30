module mB_hp (input logic [P:0] a, output logic [7:0] o);
  parameter P = 'h5;
  assign o = 8'(a);
endmodule
