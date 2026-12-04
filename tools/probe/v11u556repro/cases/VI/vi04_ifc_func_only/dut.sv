int label = 7;
interface ifc;
  logic v;
  function automatic int get(); return label; endfunction
endinterface
module top(output int o);
  ifc i();
  assign o = i.v;
endmodule
