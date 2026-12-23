module dut (output logic [31:0] o, output logic [7:0] p);
  localparam real R = 300.0;
  assign o = R;
  assign p = R;
endmodule
