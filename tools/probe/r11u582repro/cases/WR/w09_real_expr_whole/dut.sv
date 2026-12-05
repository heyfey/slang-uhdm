module dut (output logic [31:0] o);
  localparam real R = 1.5 + 0.5;
  assign o = R;
endmodule
