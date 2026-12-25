module sub(input a, output b);
  assign b = a;
endmodule
module top(input x, output [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    (* k = 1 *)
    sub u(.a(x), .b(y[i]));
  end
endmodule
