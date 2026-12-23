module dut (output logic [15:0] s0, s1, s2);
  localparam int N = 4;
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] l;
    l = '0;
    for (int i = 0, j = 3; i < 4; ++i, --j) l[j] = 16'(i);
    return l;
  endfunction
  localparam bit [N-1:0][15:0] T = f(N);
  assign s0 = T[0];
  assign s1 = T[1];
  assign s2 = T[3];
endmodule
