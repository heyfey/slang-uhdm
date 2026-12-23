module m1 (output logic [15:0] s0, s1);
  function automatic bit [3:0][15:0] f(int n);
    bit [3:0][15:0] l;
    l = '0;
    for (int i = 0; i < 4; ++i) l[i] = 16'(n + i);
    return l;
  endfunction
  localparam bit [3:0][15:0] T = f(4);
  assign s0 = T[1];
  assign s1 = T[3];
endmodule
module m2 (output logic [15:0] s0, s1);
  function automatic bit [3:0][15:0] f(int n);
    bit [3:0][15:0] l;
    l = '0;
    for (int i = 0; i < 4; ++i) l[i] = 16'(n * 3 + i);
    return l;
  endfunction
  localparam bit [3:0][15:0] T = f(2);
  assign s0 = T[1];
  assign s1 = T[3];
endmodule
module dut (output logic [15:0] a0, a1, b0, b1);
  m1 u1 (.s0(a0), .s1(a1));
  m2 u2 (.s0(b0), .s1(b1));
endmodule
