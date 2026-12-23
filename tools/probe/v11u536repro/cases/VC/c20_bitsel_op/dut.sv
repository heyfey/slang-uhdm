module leaf(input logic a);
endmodule
module mid #(parameter SZ = 16)(input logic [31:0] x);
  leaf u(.a(x[$clog2(SZ)+1]));
endmodule
module top; logic [31:0] x; mid m(.x(x)); endmodule
