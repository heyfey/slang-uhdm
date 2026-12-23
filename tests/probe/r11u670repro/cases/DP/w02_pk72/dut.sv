module top(output logic [71:0] o);
  logic [8:0][7:0] p;
  assign p = '{default: 8'hA5};
  assign o = p;
endmodule
