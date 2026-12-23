module top(output logic [63:0] o);
  logic [3:0][15:0] p;
  assign p = '{default: 16'h0001};
  assign o = p;
endmodule
