module sub #(parameter P = 4'b1x0x) (output [7:0] o);
  assign o = P;
endmodule
module top(output [7:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gb
    sub u(o[g]);
  end
endmodule
