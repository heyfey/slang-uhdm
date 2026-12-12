class pair #(type A = int, type B = byte); A first; B second; endclass
class types;
  typedef pair#(shortint, longint) pr_t;
endclass
class pool; types::pr_t e; endclass
module top; initial begin pool p = new; end endmodule
