parameter int unsigned UT = 3;
parameter int unsigned RB = 4;
parameter int unsigned HI = 9;
parameter int unsigned LO = 2;
module ch(input logic a, input logic [15:0] w, output logic [8:0] z);
  if (1) begin : g
    assign z = {a, w[UT +: 4]};
  end
endmodule
module top(input logic a, input logic [15:0] w, output logic [8:0] z0, output logic [8:0] z1);
  ch u0(.a(a), .w(w), .z(z0));
  ch u1(.a(a), .w(w), .z(z1));
endmodule
