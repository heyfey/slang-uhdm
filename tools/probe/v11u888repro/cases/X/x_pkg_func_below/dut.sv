package pk;
  function int fn(input int v);
    return v;
  endfunction
  export "DPI-C" function fn;
endpackage
module t;
endmodule
