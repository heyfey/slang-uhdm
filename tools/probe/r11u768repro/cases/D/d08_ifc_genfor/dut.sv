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
  for (genvar i = 0; i < 3; i++) begin : g
    p::sev_t s;
    assign s = p::SEV_WARN;
  end
endinterface
module top;
  ifc i();
endmodule
