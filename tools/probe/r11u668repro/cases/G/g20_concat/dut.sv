module sub (input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top (output logic [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.a({i[1:0], 2'b01}), .y(y[i]));
  end
endmodule
