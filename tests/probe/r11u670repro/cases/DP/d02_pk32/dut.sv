module top(output logic [31:0] o);
  logic [1:0][15:0] p;
  assign p = '{default: 16'h1234};
  assign o = p;
endmodule
