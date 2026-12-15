module top(output logic o);
  interface class ic #(type T = int);
    pure virtual function T get();
  endclass
  class impl implements ic #(byte);
    virtual function byte get();
      return 8'd1;
    endfunction
  endclass
  assign o = 1'b0;
endmodule
