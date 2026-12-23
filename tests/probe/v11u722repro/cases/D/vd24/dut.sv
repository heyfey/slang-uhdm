module m #(parameter int W = 8, parameter logic [3:0] NIB = 4'h9) (input logic s, output logic [16-1:0] q);
  localparam int LC = 3;
  for (genvar k = 0; k < 3; k++) begin : g
    logic [16-1:0] x;
    assign x = {{2{NIB + 4'h1}}, 8'h0};
  end
  assign q = g[0].x;
endmodule
module top (input logic s, output logic [127:0] q0, q1);
  m #(.W(8)) u0 (.s(s), .q(q0[7:0]));
  m #(.W(4), .NIB(4'h6)) u1 (.s(s), .q(q1[7:0]));
endmodule
