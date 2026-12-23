module top(output logic [7:0] o);
  logic [7:0] m [2][2];
  assign m[0] = '{default: 8'h5};
  assign m[1] = '{8'h1, 8'h2};
  assign o = m[0][0];
endmodule
