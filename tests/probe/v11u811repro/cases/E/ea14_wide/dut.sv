module dut(output logic [7:0] o);
  localparam logic [69:0] T [3] = '{default: 70'h1};
  assign o = 8'h0;
endmodule
