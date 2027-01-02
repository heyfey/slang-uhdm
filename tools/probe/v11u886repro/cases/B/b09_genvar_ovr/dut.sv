module top(input a, input [15:0] v, output y);
  for (genvar i = 0; i < 3; i++) begin : g
    foo #(.Q(i)) u(.y(), .a(a));
  end
  assign y = a;
endmodule
