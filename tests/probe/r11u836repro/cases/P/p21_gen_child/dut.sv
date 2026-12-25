module sub(a, b);
  (* k = "v" *)
  input a;
  wire a;
  output b;
  wire b;
  assign b = a;
endmodule
module top(input x, output [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.a(x), .b(y[i]));
  end
endmodule
