module sub (input logic x);
endmodule
module top (input logic a);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u [2] (.x(1'b1));
  end
endmodule
