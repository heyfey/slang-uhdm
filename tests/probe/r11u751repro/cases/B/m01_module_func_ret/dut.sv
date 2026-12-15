module top;
  function automatic process f();
    return process::self();
  endfunction
endmodule
