module dut (output logic [7:0] o);
  localparam shortreal R = 1.25;
  wire [7:0] w = R;
  assign o = w;
endmodule
