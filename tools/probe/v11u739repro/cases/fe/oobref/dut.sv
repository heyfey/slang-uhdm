package pk;
  typedef bit [63:0] ad_t;
  class mem_c;
    extern function int get(ad_t off, ref ad_t addr[]);
  endclass
  function int mem_c::get(ad_t off, ref ad_t addr[]);
    foreach (addr[i]) begin
      addr[i] = addr[i] + off;
    end
    return 0;
  endfunction
endpackage
module top;
endmodule
