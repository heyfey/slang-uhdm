module top (output logic [7:0] o);
  localparam logic [7:0] T [2] = '{8'h1, 8'h2};
  wire [7:0] w = T[1];
  assign o = w;
endmodule
