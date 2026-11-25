module leaf(input logic [1:0] a);
endmodule
module mid #(parameter SZ = 16)(input logic [31:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    leaf u(.a(x[$clog2(SZ)+i -: 2]));
  end
endmodule
module top; logic [31:0] x; mid m(.x(x)); endmodule
