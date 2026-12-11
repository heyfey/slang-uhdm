module ch(input logic [3:0] a [5:2], output logic [7:0] q);
  logic [$high(a)-$low(a)+1:0] x;
  logic y [$high(a):$low(a)];
  assign x = a[2];
  assign q = x;
endmodule
module top(input logic [3:0] a [5:2], output logic [7:0] o [5]);
  for (genvar i = 0; i < 3; i++) begin : l
    ch c (.a(a), .q(o[i]));
  end
  ch c3 (.a(a), .q(o[3]));
  ch c4 (.a(a), .q(o[4]));
endmodule
