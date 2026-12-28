module top;
  function automatic shortreal f();
    return '1;
  endfunction
  shortreal a;
  initial a = f();
endmodule
