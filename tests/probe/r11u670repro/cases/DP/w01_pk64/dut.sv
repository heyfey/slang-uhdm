module top(output logic [63:0] o);
  logic [7:0][7:0] p;
  assign p = '{default: 8'hA5};
  assign o = p;
endmodule
