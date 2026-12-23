module top(output logic [63:0] o);
  logic [1:0][31:0] p;
  assign p = '{default: 32'h1234_5678};
  assign o = p;
endmodule
