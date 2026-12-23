package pk;
  function automatic logic [7:0] f();
    logic [7:0] r;
    r = '0;
    for (int unsigned i = 0; i < 4; ++i)
      r[i] = 1'b1;
    for (int unsigned i = 0; i < 2; ++i)
      r[i+4] = 1'b1;
    return r;
  endfunction
endpackage
module dut (output logic [7:0] o);
  assign o = pk::f();
endmodule
