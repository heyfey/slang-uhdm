module top(output logic [127:0] o);
  logic [3:0][31:0] p;
  assign p = '{default: 5};
  assign o = p;
endmodule
