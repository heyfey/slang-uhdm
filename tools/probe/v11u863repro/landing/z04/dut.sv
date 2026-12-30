module sub #(parameter W = 2, parameter M = 0) (input [W:0] d, output [W:0] q);
  wire [W:0] t;
  assign t = M ? d : ~d;
  assign q = M ? W : t;
endmodule
module top (input [4:0] d, output [4:0] q0, output [2:0] q1);
  sub #(.W(4), .M(1)) u0 (.d(d), .q(q0));
  sub u1 (.d(d[2:0]), .q(q1));
  for (genvar i = 0; i < 2; i++) begin : g
    localparam K = 2;
    logic [K:0] r;
  end
endmodule
