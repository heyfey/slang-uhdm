package p;
  localparam logic [7:0] T [3] = '{default: 8'h5A};
endpackage
module dut(output logic [7:0] o);
  assign o = p::T[1];
endmodule
