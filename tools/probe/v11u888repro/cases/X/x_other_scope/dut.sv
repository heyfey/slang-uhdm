package pk;
  function void f;
  endfunction
endpackage
module t;
  import pk::*;
  export "DPI-C" function f;
endmodule
