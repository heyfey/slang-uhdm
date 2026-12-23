package pk; parameter int SZ = 32; endpackage
module leaf #(parameter W = 4)(input logic [W-1:0] a);
endmodule
module mid(input logic [31:0] x);
  import pk::*;
  leaf #(.W($clog2(SZ))) u(.a(x[$clog2(SZ)-1:0]));
  leaf #(.W($clog2(pk::SZ))) v(.a(x[$clog2(pk::SZ)-1:0]));
endmodule
module top; logic [31:0] x; mid m(.x(x)); endmodule
