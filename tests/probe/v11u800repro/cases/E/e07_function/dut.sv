module dut;
  function automatic void f();
    fork : fn join_none : fn
    fork join_none
  endfunction
  initial f();
endmodule
