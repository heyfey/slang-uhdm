module c1(input logic a, output logic y); assign y = a; endmodule
module top(output logic [2:0] z);
  for (genvar i = 0; i < 3; i++) begin : g
    c1 u(.a(i[0]), .y(z[i]));
  end
endmodule
