module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter logic [3:0] K = 4'b0101)(output logic [1:0] z);
  for (genvar i = 0; i < 2; i++) begin : g
    child u(.a(i[3:0] | K[3:0]), .y(z[i]));
  end
endmodule
