module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  for (genvar i = 0; i < 3; i++) begin : g
    foo #(.Q(P)) u(.x(P), .y(), .a(a));
  end
  assign y = a;
endmodule
