module dut #(parameter int K = 2) (output logic [7:0] o);
  function automatic logic [7:0] f();
    logic [7:0] r;
    r = 0;
    for (int i = 0; i < 2; i++) r[i * K +: 2] = 2'b11;
    return r;
  endfunction
  localparam logic [7:0] P = f();
  assign o = P;
endmodule
