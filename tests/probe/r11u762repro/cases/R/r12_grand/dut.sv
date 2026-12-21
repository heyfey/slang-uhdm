package p;
  class b; typedef int unsigned size_t; endclass
  class c extends b; endclass
  class d extends c;
    function size_t size(); return 0; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
