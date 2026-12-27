module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  parameter W = 3;
  sub u(.a(x), .y(y));
  if (1) begin : g
    localparam W = 5;
    sub v(.a(W + 1), .y());
  end
endmodule
