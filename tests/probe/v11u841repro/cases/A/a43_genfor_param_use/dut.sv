module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  parameter W = 3;
  for (genvar i = 0; i < 3; i++) begin : g
    sub v(.a(W + i), .y());
  end
  assign y = x;
endmodule
