module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top(input logic [3:0] s, input logic c, output logic [1:0] z);
  for (genvar i = 0; i < 2; i++) begin : g
    child u(.a(s + (i[3:0] - 4'd1)), .y(z[i]));
  end
endmodule
