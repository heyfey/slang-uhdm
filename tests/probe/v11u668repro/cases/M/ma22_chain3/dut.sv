module c2(input logic [1:0] a, output logic y);
  if (1) begin : g
    bit [3:0] m [4];
    assign y = ^m[a];
  end
endmodule
module c1(input logic [1:0] a, output logic y);
  c2 u(.a(a), .y(y));
endmodule
module top(input logic [1:0] a, output logic y);
  c1 u(.a(a), .y(y));
endmodule
