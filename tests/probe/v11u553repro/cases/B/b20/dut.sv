module dut #(parameter int N = 2) (output logic [3:0] y [N]);
  function automatic logic [3:0] f(int k);
    logic [3:0] d;
    d = '0;
    d[k] = 1'b1;
    return d;
  endfunction
  for (genvar i = 0; i < N; i++) begin : gg
    assign y[i] = f(i);
  end
endmodule
