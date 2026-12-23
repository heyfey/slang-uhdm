module dut #(parameter int N = 3) (output logic [15:0] o);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[0] = 16'(n * n);
    return l;
  endfunction
  localparam bit [1:0][15:0] P = mk(N);
  assign o = P[0];
endmodule
