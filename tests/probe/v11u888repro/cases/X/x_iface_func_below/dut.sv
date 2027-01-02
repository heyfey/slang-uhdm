interface ii;
  function void fn;
  endfunction
  export "DPI-C" function fn;
endinterface
module t;
  ii u();
endmodule
