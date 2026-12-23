package p;
  localparam W = 8;
  localparam U = 8'(24);
  localparam V = (W)'('b0001_1000);
endpackage
module top #(parameter Q = 1) (input logic [7:0] a, output logic [2:0] y);
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    assign y[i] = (a == U) | (a inside {V});
  end
endmodule
