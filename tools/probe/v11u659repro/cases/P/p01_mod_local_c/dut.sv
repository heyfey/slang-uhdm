module top (input logic [7:0] a, output logic y);
  localparam W = 8;
  localparam U = 8'(24);
  assign y = a == U;
endmodule
