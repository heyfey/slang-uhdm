module dut #(parameter int K = 1) (output logic [15:0] o);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[1] = 16'(n + 7);
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(2);
  assign o = P[K];
endmodule
