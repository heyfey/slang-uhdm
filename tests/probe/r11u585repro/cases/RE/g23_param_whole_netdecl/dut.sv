module dut (output logic [7:0] o);
  localparam real R = 3.0;
  wire [7:0] w = R;
  assign o = w;
endmodule
