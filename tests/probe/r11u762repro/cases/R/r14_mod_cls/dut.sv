module top;
  class c; typedef int unsigned size_t; endclass
  class d extends c;
    function size_t size(); return 0; endfunction
  endclass
  d h; initial h = new;
endmodule
