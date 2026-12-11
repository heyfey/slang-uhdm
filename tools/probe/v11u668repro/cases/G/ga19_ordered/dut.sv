module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top(output logic [1:0] z);
  for (genvar i = 0; i < 2; i++) begin : g
    child u(i[3:0], z[i]);
  end
endmodule
