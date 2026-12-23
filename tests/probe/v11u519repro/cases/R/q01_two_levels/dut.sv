package p;
  function automatic logic k();
    return 1'b1;
  endfunction
  function automatic logic g();
    return k();
  endfunction
  function automatic logic h();
    return g();
  endfunction
endpackage
module dut(output logic o);
  assign o = p::h();
endmodule
