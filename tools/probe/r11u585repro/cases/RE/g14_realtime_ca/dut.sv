module dut (output logic [7:0] o);
  localparam realtime R = 1.25;
  assign o = R;
endmodule
