module dut(output logic o);
  localparam real P = 2e0;
  realtime a;
  assign a = P;
  assign o = 1'b0;
endmodule
