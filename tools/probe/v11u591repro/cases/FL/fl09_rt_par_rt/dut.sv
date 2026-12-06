module dut(output logic o);
  localparam realtime P = 1.0e10;
  realtime a;
  assign a = P;
  assign o = 1'b0;
endmodule
