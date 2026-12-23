module c1(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic [3:0] s, input logic c, output logic [1:0] z);
  for (genvar i = 0; i < 2; i++) begin : g
    c1 u(.a(c ? i[0] : 1'b0), .y(z[i]));
  end
endmodule
