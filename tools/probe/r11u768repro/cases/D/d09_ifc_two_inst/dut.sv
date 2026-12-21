package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  class ro;
    function int lvl(sev_t s, string id);
      return 0;
    endfunction
  endclass
  task automatic tk(sev_t s);
  endtask
endpackage
interface ifc;
  p::sev_t s;
  initial $display(p::SEV_ERR);
  assign s = p::SEV_WARN;
endinterface
module top;
  ifc i1();
  ifc i2();
endmodule
