module dut (output logic [15:0] o);
  localparam int P = 5;
  assign o = $unsigned({4'(P), 4'h3});
endmodule
