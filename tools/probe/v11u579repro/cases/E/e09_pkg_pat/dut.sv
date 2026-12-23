package pk;
  localparam logic [3:0][7:0] T = '{8'h1F, 8'h2E, 8'h3D, 8'h4C};
endpackage
module dut (output logic [7:0] o);
  assign o = pk::T[1];
endmodule
