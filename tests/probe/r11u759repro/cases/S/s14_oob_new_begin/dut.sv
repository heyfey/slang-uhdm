package p;
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      bit found;
      found = 1'b1;
    end
  endfunction
endpackage
module top;
  p::comp h; initial h = new;
endmodule
