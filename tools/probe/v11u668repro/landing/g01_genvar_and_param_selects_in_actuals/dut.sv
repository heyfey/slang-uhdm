module child(input logic [1:0] a, input logic b, output logic y);
  assign y = a[0] ^ a[1] ^ b;
endmodule
module top #(parameter int P = 6)(output logic [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    child u(.a(i[1:0]), .b(i[0]), .y(y[i]));
  end
endmodule
