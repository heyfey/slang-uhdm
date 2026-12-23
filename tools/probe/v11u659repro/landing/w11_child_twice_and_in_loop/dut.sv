package pk;
  localparam W = 8;
  localparam K = 8'(24);
  localparam U = 8'b??1?_????;
  localparam V = (W)'('b1???_0000);
  localparam X = W'('b0000_1???);
  localparam [7:0] R = 8'h5a;
  localparam P = 3;
endpackage
module ch(input logic [7:0] a, output logic o);
  import pk::*;
  assign o = a inside {U};
endmodule
module top(input logic [7:0] a, output logic [4:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    ch c (.a(a), .o(o[i]));
  end
  ch c1 (.a(a), .o(o[3]));
  ch c2 (.a(~a), .o(o[4]));
endmodule
