module dut #(parameter int unsigned K [0:1] = '{2, 5}) (output logic [7:0] o);
  function automatic logic [7:0] f();
    logic [7:0] r;
    r = 0;
    for (int i = 0; i < 2; i++) r[K[i]] = 1'b1;
    return r;
  endfunction
  localparam logic [7:0] P = f();
  assign o = P;
endmodule
