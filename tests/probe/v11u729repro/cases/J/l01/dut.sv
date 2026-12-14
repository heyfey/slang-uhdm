module dut (output logic [7:0] o, output logic [7:0] o2);
  function automatic logic [7:0] f();
    logic [7:0] r;
    r = '0;
    for (int unsigned i = 0; i < 4; ++i) r[i] = 1'b1;
    return r;
  endfunction
  function automatic logic [7:0] g();
    logic [7:0] r;
    r = '0;
    for (int i = 0; i < 4; ++i) r[i] = 1'b1;
    for (int i = 0; i < 2; ++i) r[i+4] = 1'b1;
    return r;
  endfunction
  assign o = f();
  assign o2 = g();
endmodule
