module top(output logic [79:0] o);
  logic [79:0] m [0:1];
  assign m = '{default: '1};
  assign o = m[0];
endmodule
