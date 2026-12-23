module child #(parameter int N = 5, parameter int K = 1) (output logic [15:0] s0, s1, output logic [7:0] k);
  function automatic bit [3:0][15:0] f(int n);
    bit [3:0][15:0] l;
    l = '0;
    for (int i = 0; i < 4; ++i) l[i] = 16'(n + i);
    return l;
  endfunction
  localparam bit [3:0][15:0] T = f(7);
  assign s0 = T[1];
  assign s1 = T[3];
  assign k = 8'(K);
endmodule
module dut (output logic [15:0] a0, a1, b0, b1, output logic [7:0] ka, kb);
  child u1 (.s0(a0), .s1(a1), .k(ka));
  child #(.K(2)) u2 (.s0(b0), .s1(b1), .k(kb));
endmodule
