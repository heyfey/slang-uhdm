localparam W = 8;
localparam U = (W)'('b??1?_????);
module top (input logic [7:0] a, output logic y);
  assign y = a inside {U};
endmodule
