module dut (output logic [15:0] s0, s1, s2);
  localparam int N = 4;
  function automatic bit signed [N-1:0][15:0] f(int n);
    bit signed [N-1:0][15:0] l;
    l = '0;
    if (n > 0) l[0] = -16'sd3;
    l[1] = 16'(n);
    return l;
  endfunction
  localparam bit signed [N-1:0][15:0] T = f(N);
  assign s0 = T[0];
  assign s1 = T[1];
  assign s2 = T[3];
endmodule
