class C #(parameter P = 1);
  static int v = P;
endclass
module top (output int o);
  assign o = C#(8'h12)::v;
endmodule
