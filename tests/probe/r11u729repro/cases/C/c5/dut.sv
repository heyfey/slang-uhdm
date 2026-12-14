module dut (output logic [7:0] o);
  function automatic logic [7:0] f();
    logic [7:0] r;
    for (int unsigned i = 0; i < 1; ++i) r[i] = 1'b0;
    r = '0;
    for (int unsigned i = 0; i < 4; ++i)
      r[i] = 1'b1;
    for (int unsigned i = 0; i < 2; ++i)
      r[i+4] = 1'b1;
    return r;
  endfunction
  assign o = f();
endmodule
