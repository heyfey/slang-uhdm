module leaf(input logic [7:0] a);
endmodule
module mid #(parameter SZ = 8)(input logic [7:0] x [16]);
  leaf u(.a(x[$clog2(SZ)]));
endmodule
module top; logic [7:0] x [16]; mid m(.x(x)); endmodule
