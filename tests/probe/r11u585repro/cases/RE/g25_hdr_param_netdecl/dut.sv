module dut #(parameter real R = 1.25) (output logic [7:0] o);
  wire [7:0] w = R;
  assign o = w;
endmodule
