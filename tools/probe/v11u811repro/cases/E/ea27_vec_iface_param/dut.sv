interface ifc;
  localparam logic [7:0] X = 8'h5A;
  localparam logic [7:0] T [3] = '{default: X};
endinterface
module dut(output logic [7:0] o);
  ifc i();
  assign o = 8'h0;
endmodule
