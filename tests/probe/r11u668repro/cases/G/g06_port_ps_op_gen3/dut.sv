module sub (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic [1:0] s, output logic [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.a(s == i[1:0]), .y(y[i]));
  end
endmodule
