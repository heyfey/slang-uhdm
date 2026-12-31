interface ifc;
  logic v;
  modport mp(input v);
endinterface
class holder;
  virtual ifc vi;
  function virtual ifc get();
    return vi;
  endfunction
  function virtual interface ifc get2();
    return vi;
  endfunction
  function virtual ifc.mp get3();
    return vi;
  endfunction
endclass
module top;
  ifc i();
  holder h;
endmodule
