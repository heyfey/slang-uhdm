module mG11 (output logic [7:0] o);
  parameter P = 3'b101;
  logic [P:0] q = '1;
  var logic [P:0] v;
  assign o = 8'(q);
endmodule
