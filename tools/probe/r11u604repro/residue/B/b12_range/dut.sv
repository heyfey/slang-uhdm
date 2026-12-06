module top (output logic [7:0] o);
  logic [$bits(struct packed { int x; shortint y; })-1:0] w;
  assign w = '0;
  assign o = w[7:0];
endmodule
