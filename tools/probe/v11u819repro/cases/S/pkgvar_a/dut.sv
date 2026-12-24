package pk;
  localparam int PN = 2;
  logic [(4'd1 << 3):0] pv;
endpackage
module dut (output logic o);
  assign o = pk::pv[0];
endmodule
