module top(output logic [71:0] o);
  logic [8:0][7:0] p;
  assign p = '{default: 8'hxz};
  assign o = p;
endmodule
