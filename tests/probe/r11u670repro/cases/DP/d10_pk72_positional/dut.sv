module top(output logic [71:0] o);
  logic [8:0][7:0] p;
  assign p = '{8'h1, 8'h2, 8'h3, 8'h4, 8'h5, 8'h6, 8'h7, 8'h8, 8'h9};
  assign o = p;
endmodule
