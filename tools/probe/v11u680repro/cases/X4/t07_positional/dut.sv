module top(output logic [7:0] o);
  logic [7:0] k [0:3];
  assign k = '{8'h1, 8'h2, 8'h3, 8'h4};
  assign o = k[2];
endmodule
