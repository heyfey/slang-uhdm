package p;
  function automatic int g();
    return 6;
  endfunction
  function automatic int h();
    return g();
  endfunction
endpackage
module dut(output logic [7:0] o);
  localparam int P = p::h();
  assign o = P;
endmodule
