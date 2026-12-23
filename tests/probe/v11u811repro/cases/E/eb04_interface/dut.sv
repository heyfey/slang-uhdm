interface ifc;
  localparam logic [7:0] T [3] = '{default: 8'h5A};
endinterface
module dut(output logic [7:0] o);
  ifc i();
  assign o = 8'h0;
endmodule
