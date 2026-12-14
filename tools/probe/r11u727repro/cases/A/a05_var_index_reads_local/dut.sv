module dut (output logic [15:0] s0);
  localparam int N = 5;
  localparam bit [N-1:0][15:0] A = {16'd5, 16'd4, 16'd3, 16'd2, 16'd1};
  function automatic bit [N-1:0][15:0] f(bit [N-1:0][15:0] a, int n);
    bit [N-1:0][15:0] l;
    int i;
    l = '0; i = 1;
    l[i] = l[i-1] + 1;
    return l;
  endfunction
  localparam bit [N-1:0][15:0] SUB = f(A, N);
  assign s0 = SUB[1];
endmodule
