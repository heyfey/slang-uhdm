package pk;
  localparam real P = 1.0e10;
endpackage
module dut(output logic o);
  realtime a;
  assign a = pk::P;
  assign o = 1'b0;
endmodule
