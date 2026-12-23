package pk;
  localparam logic [7:0] T [2] = '{8'h1, 8'h2};
endpackage
module top (output logic [7:0] o);
  assign o = pk::T[1];
endmodule
