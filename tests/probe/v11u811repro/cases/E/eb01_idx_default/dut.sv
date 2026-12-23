module dut(output logic [7:0] o);
  localparam logic [7:0] T [3] = '{0: 8'h1, default: 8'h5A};
  assign o = 8'h0;
endmodule
