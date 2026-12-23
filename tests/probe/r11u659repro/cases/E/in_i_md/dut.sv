module top (input logic [19:0] a, output logic y);
  localparam int U = 20'h0_8000;
  assign y = a inside {U};
endmodule
