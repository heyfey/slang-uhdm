module leaf #(parameter SZ = 4)(input logic [SZ-1:0] a);
endmodule
module mid #(parameter SZ = 32)(input logic [31:0] x);
  leaf #(.SZ($clog2(SZ))) u(.a(x[$clog2(SZ)-1:0]));
endmodule
module top; logic [31:0] x; mid m(.x(x)); endmodule
