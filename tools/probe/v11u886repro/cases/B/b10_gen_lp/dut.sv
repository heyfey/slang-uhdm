module top(input a, input [15:0] v, output y);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam [3:0] P = i;
    foo u(.x(P), .y(), .a(a));
  end
  assign y = a;
endmodule
