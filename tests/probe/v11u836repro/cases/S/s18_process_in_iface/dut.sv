interface bus(input logic c);
  logic d;
  (* k = "v" *) always @(posedge c) d <= ~d;
endinterface
module top(input logic c);
  bus b(.c(c));
endmodule
