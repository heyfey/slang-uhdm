module dut (output logic [7:0] o);
  localparam int R = 5;
  wire [7:0] w = R;
  assign o = w;
endmodule
