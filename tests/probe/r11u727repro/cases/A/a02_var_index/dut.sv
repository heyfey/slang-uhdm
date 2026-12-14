module dut (output logic [15:0] s0);
  localparam int N = 5;
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] l;
    int k;
    l = '0; k = 0;
    l[k] = 16'(n);
    return l;
  endfunction
  localparam bit [N-1:0][15:0] SUB = f(N);
  assign s0 = SUB[0];
endmodule
