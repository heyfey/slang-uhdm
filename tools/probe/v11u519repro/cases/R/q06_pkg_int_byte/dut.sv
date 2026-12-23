package p;
  function automatic shortint g();
    return 16'sd9;
  endfunction
  function automatic shortint h();
    return g();
  endfunction
endpackage
module dut(output shortint o);
  assign o = p::h();
endmodule
