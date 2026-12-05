module dut (output logic [63:0] o);
  localparam realtime R = 1.0e10;
  assign o = R;
endmodule
