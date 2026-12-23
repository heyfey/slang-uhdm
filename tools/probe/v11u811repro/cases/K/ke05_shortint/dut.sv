module dut(output logic [7:0] o);
  localparam shortint X = 90;
  localparam shortint T [3] = '{default: X};
  assign o = 8'h0;
endmodule
