module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  sub u(.a(x), .y(y));
  for (genvar i = 0; i < 3; i++) begin : g
    sub v(.a(i + 1), .y());
  end
endmodule
