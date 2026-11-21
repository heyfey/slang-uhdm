package p;
  function automatic string g(int x);
    return "x";
  endfunction
  function automatic string h(int x);
    return g(x);
  endfunction
endpackage
module dut(output int y);
  assign y = 1;
endmodule
