module dut (output logic [127:0] s0, s1, s2);
  localparam int N = 4;
  function automatic bit [N-1:0][127:0] f(int n);
    bit [N-1:0][127:0] l;
    l = '0;
    if (n > 0) l[0] = 128'h8000_0000_0000_0000_0000_0000_0000_0004;
    l[1] = 128'(n);
    return l;
  endfunction
  localparam bit [N-1:0][127:0] T = f(N);
  assign s0 = T[0];
  assign s1 = T[1];
  assign s2 = T[3];
endmodule
