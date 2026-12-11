module top(output logic [127:0] o);
  logic [3:0][31:0] p;
  assign p = '{default: 32'h1234_5678};
  assign o = p;
endmodule
