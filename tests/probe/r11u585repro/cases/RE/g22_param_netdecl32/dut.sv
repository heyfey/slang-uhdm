module dut (output logic [31:0] o);
  localparam real R = 1.25;
  wire [31:0] w = R;
  assign o = w;
endmodule
