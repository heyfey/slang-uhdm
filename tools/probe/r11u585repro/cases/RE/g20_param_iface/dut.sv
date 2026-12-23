interface ifc (output logic [7:0] o);
  localparam real R = 1.25;
  assign o = R;
endinterface
module dut (output logic [7:0] o);
  ifc i (.o(o));
endmodule
