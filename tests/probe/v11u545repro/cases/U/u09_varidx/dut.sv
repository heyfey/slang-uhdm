module top (input logic i, output logic [7:0] o);
  localparam logic [7:0] T [2] = '{8'h1, 8'h2};
  assign o = T[i];
endmodule
