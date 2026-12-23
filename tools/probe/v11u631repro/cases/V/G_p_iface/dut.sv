interface ifc;
  localparam real Q = 0.25;
  logic o;
  assign o = Q ? 1'b1 : 1'b0;
endinterface
module dut(output logic o);
  ifc u();
  assign o = u.o;
endmodule
