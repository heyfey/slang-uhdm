`define D(p) wire ``p``_w = 1'b0;
module m;
  for (genvar i = 0; i < 3; i++) begin : g
    `D(x)
  end
  wire tail_w = 1'b0;
endmodule
