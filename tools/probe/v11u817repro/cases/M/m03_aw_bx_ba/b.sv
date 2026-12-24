import p::K;
class C;
  int x = K;
endclass
module other(output int o);
  C c;
  assign o = K;
endmodule
