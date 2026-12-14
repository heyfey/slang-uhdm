module dut (output logic [15:0] s0, s1, s2);
  localparam int N = 4;
  function automatic bit [N-1:0][15:0] g(int n);
    bit [N-1:0][15:0] l;
    l = '0;
    for (int i = 0; i < N; ++i) l[i] = 16'(n + i);
    return l;
  endfunction
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] l;
    l = g(n);
    l[3] = 16'hFFFF;
    return l;
  endfunction
  localparam bit [N-1:0][15:0] T = f(N);
  assign s0 = T[0];
  assign s1 = T[1];
  assign s2 = T[3];
endmodule
