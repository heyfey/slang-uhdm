interface ifc (output logic [31:0] o);
  localparam real R = 2.0;
  assign o = R;
endinterface
module dut (output logic [31:0] o);
  ifc i(.o(o));
endmodule
