module top(output logic [7:0] o);
  logic [7:0] m [1:0];
  assign m = '{1: 8'h28, default: 8'h29};
  assign o = m[0];
endmodule
