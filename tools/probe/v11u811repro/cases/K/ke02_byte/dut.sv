module dut(output logic [7:0] o);
  localparam byte X = 8'h5A;
  localparam byte T [3] = '{default: X};
  assign o = 8'h0;
endmodule
