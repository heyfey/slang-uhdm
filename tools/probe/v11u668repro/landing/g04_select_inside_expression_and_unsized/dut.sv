module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top(output logic [1:0] y, output logic [1:0] z);
  for (genvar i = 0; i < 2; i++) begin : g
    child u0(.a({2'b00, i[1:0]}), .y(y[i]));
    child u1(.a(i[3:0] + 'h1), .y(z[i]));
  end
endmodule
