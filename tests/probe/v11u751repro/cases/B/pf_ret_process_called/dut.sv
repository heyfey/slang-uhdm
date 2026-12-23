package p;
  function process f();
    return null;
  endfunction
endpackage
module top;
  initial begin
    process q;
    q = p::f();
  end
endmodule
