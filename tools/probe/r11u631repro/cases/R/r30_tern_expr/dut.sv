module dut(output logic o);
  localparam real Q = 0.25;
  assign o = (Q * 2) ? 1'b1 : 1'b0;
endmodule
