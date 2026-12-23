interface ifc;
  localparam logic [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C};
  logic [7:0] o;
  assign o = P[1];
endinterface
module dut (output logic [7:0] o);
  ifc u();
  assign o = u.o;
endmodule
