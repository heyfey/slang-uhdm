module top;
  function automatic realtime f();
    return '1;
  endfunction
  realtime a;
  initial a = f();
endmodule
