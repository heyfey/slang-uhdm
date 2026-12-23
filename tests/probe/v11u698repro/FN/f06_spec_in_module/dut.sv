class shared #(type T = int); T value; endclass
module top; shared#(byte) h; initial h = new; endmodule
