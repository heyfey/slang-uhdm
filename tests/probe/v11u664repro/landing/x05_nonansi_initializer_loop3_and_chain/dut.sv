module ch(a, q);
  input a;
  output reg [3:0] q = 4'd9;
endmodule
module mid(input logic a, output logic [3:0] q);
  ch u (.a(a), .q(q));
endmodule
module top(a, o, t);
  input a;
  output [3:0] o [4];
  output reg t = 0;
  for (genvar i = 0; i < 3; i++) begin : l
    ch c (.a(a), .q(o[i]));
  end
  mid m (.a(a), .q(o[3]));
endmodule
