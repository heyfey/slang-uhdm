module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter int W = 4)(input logic [15:0] d, output logic [1:0] y, output logic [1:0] z, output logic w);
  for (genvar i = 0; i < 2; i++) begin : g
    child u0(.a(d[i +: W]), .y(y[i]));
    child u1(.a(d[8 -: (1 << 2)]), .y(z[i]));
  end
  child u2(.a(d[2 +: (6 - 2)]), .y(w));
endmodule
