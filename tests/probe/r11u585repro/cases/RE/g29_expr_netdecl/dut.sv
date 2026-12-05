module dut (output logic [7:0] o);
  localparam real R = 1.25;
  wire [7:0] w = R * 2.0;
  assign o = w;
endmodule
