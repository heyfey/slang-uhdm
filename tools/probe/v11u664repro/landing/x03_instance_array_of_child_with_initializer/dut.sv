module ch(input logic a, output logic [3:0] q = 4'h5);
endmodule
module top(input logic [1:0] a, output logic [3:0] o [2], output logic [7:0] p);
  ch c [1:0] (.a(a), .q(p));
  for (genvar i = 0; i < 2; i++) begin : g
    ch c (.a(a[i]), .q(o[i]));
  end
endmodule
