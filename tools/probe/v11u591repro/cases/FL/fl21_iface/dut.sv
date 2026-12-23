interface ifc;
  localparam real P = 1.0e10;
  realtime a;
  assign a = P;
endinterface
module dut(output logic o);
  ifc i();
  assign o = 1'b0;
endmodule
