package p;
  function automatic byte k();
    return 8'd3;
  endfunction
  function automatic int g();
    return k();
  endfunction
  function automatic logic [7:0] h();
    return g();
  endfunction
endpackage
module dut(output logic [7:0] o);
  assign o = p::h();
endmodule
