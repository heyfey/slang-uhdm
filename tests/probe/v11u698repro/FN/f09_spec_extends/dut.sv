class shared #(type T = int); T value; endclass
class child extends shared#(byte); endclass
module top; initial begin child c = new; end endmodule
