module m #(type T = byte) ();
  T v;
  localparam int W = $bits(T);
endmodule
