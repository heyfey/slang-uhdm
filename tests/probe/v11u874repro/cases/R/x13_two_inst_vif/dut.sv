interface ifc;
endinterface
module m;
  function virtual ifc f();
  endfunction
endmodule
module top;
  m u1();
  m u2();
endmodule
