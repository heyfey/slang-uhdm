module top (input logic [7:0] a, output logic y);
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
  assign y = a inside {U};
endmodule
