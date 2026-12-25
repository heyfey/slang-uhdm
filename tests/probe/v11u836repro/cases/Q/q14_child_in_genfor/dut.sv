module sub(a, y);
  (* k = "v" *)
  input a;
  logic a;
  output y;
  assign y = a;
endmodule
module top(input [2:0] i, output [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    sub u(.a(i[g]), .y(o[g]));
  end
endmodule
