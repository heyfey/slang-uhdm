interface ifc(o, c);
  output [7:0] o;
  input c;
  logic signed [7:0] o;
  always @(posedge c) o <= o >> 1;
endinterface
module top(input c);
  ifc u(.o(), .c(c));
endmodule
