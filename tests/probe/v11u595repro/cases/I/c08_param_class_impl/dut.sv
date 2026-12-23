interface class Ifc;
endclass
class Impl #(int N = 2) implements Ifc;
endclass
module top;
  Impl#(3) h;
endmodule
