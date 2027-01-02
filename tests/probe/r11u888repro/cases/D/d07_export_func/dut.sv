module t;
  function int sf(input int v);
    return v;
  endfunction
  export "DPI-C" function sf;
endmodule
