module top(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = S;
  for (genvar i = 0; i < 3; i++) begin : g
    foo #(.Q(SR)) u1(.y(y), .a(a));
  end
endmodule
