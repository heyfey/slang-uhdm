interface bif(input logic clk);
  logic [3:0] d;
  modport m(input d);
endinterface
interface cif;
  logic v;
endinterface
interface mid(input logic clk);
  bif b0(clk);
  bif b1(.clk(clk));
  cif c();
  logic sel;
endinterface
interface outer(input logic clk);
  mid m0(clk);
  cif c2();
endinterface
interface plain(input logic clk);
  logic z;
endinterface
module user(mid mi, input logic clk);
  logic t;
  assign t = mi.sel;
endmodule
module top(input logic clk);
  outer o(clk);
  mid direct(clk);
  mid arr[2](clk);
  plain pl(clk);
  user u(.mi(direct), .clk(clk));
  if (1) begin : g
    mid gm(clk);
  end
endmodule
