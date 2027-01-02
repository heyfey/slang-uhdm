module t;
  function int fn(input int v);
    return v;
  endfunction
  export "DPI-C" function fn;
endmodule
