module dut(output logic [7:0] o);
  localparam int X = 90;
  localparam int T [3] = '{default: X};
  assign o = 8'h0;
endmodule
