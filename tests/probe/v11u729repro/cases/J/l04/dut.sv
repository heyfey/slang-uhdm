module dut (output logic [7:0] o);
  function automatic logic [7:0] f(input int n);
    logic [7:0] r;
    r = '0;
    for (int unsigned i = 0; i < 4; ++i) r[i] = 1'b1;
    for (int i = 0; i < n; ++i) r[i+4] = 1'b1;
    return r;
  endfunction
  localparam logic [7:0] P = f(1);
  localparam logic [7:0] Q = f(2);
  assign o = P ^ Q;
endmodule
