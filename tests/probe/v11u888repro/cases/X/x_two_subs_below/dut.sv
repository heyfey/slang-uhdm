module t;
  task ta;
  endtask
  function void fb;
  endfunction
  export "DPI-C" task ta;
  export "DPI-C" function fb;
endmodule
