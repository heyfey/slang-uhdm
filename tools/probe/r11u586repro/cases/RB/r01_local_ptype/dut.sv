module dut #(parameter logic [7:0] P = 0) (output logic [7:0] o);
  localparam int unsigned W = 33;
  logic [W:0] x;
  assign o = P;
endmodule
