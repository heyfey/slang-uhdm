module top(output logic [95:0] o);
  logic [2:0][31:0] p;
  assign p = '{default: 32'h1234_5678};
  assign o = p;
endmodule
