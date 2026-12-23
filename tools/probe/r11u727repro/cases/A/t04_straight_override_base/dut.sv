module child #(parameter int N = 5) (output logic [15:0] s0, s1);

  function automatic bit [N-1:0][15:0] gsl(int n);
    bit [N-1:0][15:0] list;
    list = '0;
    list[0] = 16'(n);
    return list;
  endfunction
  localparam bit [N-1:0][15:0] SUB = gsl(N);
  assign s0 = SUB[0];
  assign s1 = SUB[1];
endmodule
module dut (output logic [15:0] a0, a1);
  child #(.N(3)) u1 (.s0(a0), .s1(a1));
endmodule
