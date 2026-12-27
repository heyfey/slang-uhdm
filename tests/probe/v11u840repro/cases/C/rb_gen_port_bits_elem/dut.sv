module sub #(parameter int W = 2) (input logic [W-1:0] d, output logic [W-1:0] q);
  assign q = d;
endmodule
module top (input logic [3:0] a [2], input logic [5:0] b, output logic [3:0] q [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.W(4)) u (.d($bits(a[i])'(b)), .q(q[i]));
  end
endmodule
