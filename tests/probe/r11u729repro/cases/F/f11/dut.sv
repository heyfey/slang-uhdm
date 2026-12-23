module dut (output logic [63:0] o);
  function automatic logic [63:0] f();
    logic [63:0] r;
    r = 0;
    for (int i = 0; i < 4; i++) r[i*4 +: 4] = 4'(i);
    return r;
  endfunction
  localparam logic [63:0] P = f();
  assign o = P;
endmodule
