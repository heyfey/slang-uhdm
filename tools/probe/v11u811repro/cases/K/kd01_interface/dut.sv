interface ifc;
  localparam logic [7:0] X = 8'h5A;
  localparam logic [7:0] T [3] = '{default: X};
  logic [7:0] w;
  assign w = T[1];
endinterface
module dut(output logic [7:0] o);
  ifc i();
  assign o = i.w;
endmodule
