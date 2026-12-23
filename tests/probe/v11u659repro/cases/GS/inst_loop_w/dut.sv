package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module sub (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a inside {U};
endmodule
module top (input logic [7:0] a, output logic [2:0] z);
  for (genvar i = 0; i < 3; i++) begin : g
    sub s (.a(a), .y(z[i]));
  end
endmodule
