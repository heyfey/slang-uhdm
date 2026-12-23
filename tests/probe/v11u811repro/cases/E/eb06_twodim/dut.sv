module dut(output logic [7:0] o);
  localparam logic [7:0] T [2][3] = '{default: 8'h5A};
  assign o = 8'h0;
endmodule
