module top;
  function automatic shortreal f();
    return 'z;
  endfunction
  shortreal a;
  initial a = f();
endmodule
