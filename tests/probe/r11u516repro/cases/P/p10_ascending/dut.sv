module top(output logic [3:0] o1);
  localparam logic [0:3][3:0] T = {4'h1, 4'h2, 4'h3, 4'h4};
  assign o1 = T[1];
endmodule
