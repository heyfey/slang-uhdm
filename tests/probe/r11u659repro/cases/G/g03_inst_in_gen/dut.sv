package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
endpackage
module sub (input logic [7:0] a, output logic y, output logic z);
  import p::*;
  assign y = a inside {U};
  assign z = a inside {S};
endmodule
module top (input logic [7:0] a, output logic y, output logic z);
  if (1) begin : g
    sub u (.a(a), .y(y), .z(z));
  end
endmodule
