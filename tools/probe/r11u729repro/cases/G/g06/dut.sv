module dut #(parameter int K = 3) (output logic [7:0] o0, o1);
  function automatic logic [7:0] f(int s);
    logic [7:0] r;
    r = 0;
    for (int i = 0; i < 2; i++) r[K + i + s] = 1'b1;
    return r;
  endfunction
  for (genvar g = 0; g < 2; g++) begin : gb
    localparam logic [7:0] P = f(g);
  end
  assign o0 = gb[0].P;
  assign o1 = gb[1].P;
endmodule
