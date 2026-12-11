module sub (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic s, output logic [3:0] y);
  for (genvar i = 0; i < 4; i++) begin : g
    sub u (.a(s == i[0]), .y(y[i]));
  end
endmodule
