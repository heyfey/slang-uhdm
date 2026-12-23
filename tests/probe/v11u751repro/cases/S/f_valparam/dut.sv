package p;
  class g #(int W=4);
    extern function void sf(bit [g::W-1:0] c);
  endclass
  function void g::sf(bit [g::W-1:0] c);
  endfunction
endpackage
module top; endmodule
