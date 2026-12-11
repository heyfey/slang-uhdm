interface ifc; logic [3:0] d; endinterface
class drv;
  virtual ifc vi;
  function new(virtual ifc v); vi = v; endfunction
  task put(logic [3:0] x); vi.d = x; endtask
endclass
module dut;
  ifc i0 ();
  drv dr;
  initial begin dr = new(i0); dr.put(4'd3); end
endmodule
