module top(output logic [7:0] o);
  byte m [0:1];
  assign m = '{default: 8'h25};
  assign o = m[0];
endmodule
