module dut (output logic [7:0] o);
  localparam real R = 1.25;
  assign o[3:0] = R;
  assign o[7:4] = 4'h0;
endmodule
