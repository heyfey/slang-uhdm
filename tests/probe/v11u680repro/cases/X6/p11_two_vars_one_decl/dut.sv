module top(output logic [15:0] o);
  logic [1:0][3:0] v = '{default: 4'h1}, w = '{0: 4'h2, default: 4'h3};
  assign o = {v, w};
endmodule
