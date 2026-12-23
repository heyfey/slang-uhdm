module top(output logic [31:0] o);
  logic [3:0][7:0] p;
  assign p = '{8'h1, 8'h2, 8'h3, 8'h4};
  assign o = p;
endmodule
