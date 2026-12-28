`define STR "hi"
module top(output [31:0] o);
  logic [31:0] a;
  assign a = `STR;
  assign o = a;
endmodule
