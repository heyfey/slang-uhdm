module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  sub u(.a(x), .y(y));
  if (1) begin : g
    localparam Q = 4;
    sub v(.a(x | |Q), .y());
  end
endmodule
