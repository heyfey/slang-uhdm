package p;
  function automatic bit g();
    return 1'b1;
  endfunction
  function automatic logic h();
    return g();
  endfunction
endpackage
module dut(output logic o);
  assign o = p::h();
endmodule
