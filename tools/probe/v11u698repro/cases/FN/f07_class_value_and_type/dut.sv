class shared #(int W = 4, type T = logic [W-1:0]); T value; endclass
class types; typedef shared#(8, byte) sh_t; endclass
class pool; types::sh_t e; endclass
module top; initial begin pool p = new; end endmodule
