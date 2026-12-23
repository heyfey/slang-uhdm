package pk;
  interface class B #(type T = int);
  endclass
endpackage
interface class D extends pk::B#(byte);
endclass
module top;
endmodule
