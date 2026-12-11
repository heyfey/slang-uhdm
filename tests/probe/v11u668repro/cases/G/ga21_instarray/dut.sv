module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top(output logic [3:0] z);
  for (genvar i = 0; i < 2; i++) begin : g
    child u[1:0] (.a(i[3:0]), .y(z[2*i+1:2*i]));
  end
endmodule
