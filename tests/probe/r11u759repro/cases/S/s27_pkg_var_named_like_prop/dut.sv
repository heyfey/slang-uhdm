package p;
  class comp;
    bit found;
    function void g(); found = 1'b0; endfunction
  endclass
  bit found;
endpackage
module top;
  p::comp h; initial begin h = new; p::found = 1'b1; end
endmodule
