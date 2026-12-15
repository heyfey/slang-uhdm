module top ();
  interface class ic;
    typedef logic [3:0] T;
  endclass
  logic [3:0] w;
  initial w = ic::T'(5);
endmodule
