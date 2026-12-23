package p;
  class c #(type T=int); typedef int unsigned size_t; endclass
  class d #(type T=int) extends c#(T);
    function size_t size(); return 0; endfunction
  endclass
endpackage
module top;
  p::d#(int) h; initial h = new;
endmodule
