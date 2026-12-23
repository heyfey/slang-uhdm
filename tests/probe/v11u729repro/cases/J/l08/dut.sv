module sub #(parameter int N = 2) (output logic [7:0] o);
  function automatic logic [7:0] f();
    logic [7:0] r;
    r = '0;
    for (int unsigned i = 0; i < 4; ++i) r[i] = 1'b1;
    for (int i = 0; i < N; ++i) r[i+4] = 1'b1;
    return r;
  endfunction
  assign o = f();
endmodule
module dut (output logic [7:0] a, b);
  sub #(.N(1)) u1 (.o(a));
  sub #(.N(3)) u2 (.o(b));
endmodule
