module leaf #(parameter int N = 2) (output logic [N-1:0][3:0] o);
  function automatic bit [N-1:0][3:0] inner_f(int n);
    bit [N-1:0][3:0] r;
    r = '1;
    return r;
  endfunction
  function automatic bit [N-1:0][3:0] outer_f(int n);
    return inner_f(n);
  endfunction
  localparam bit [N-1:0][3:0] M = outer_f(N);
  assign o = M;
endmodule
module dut (output logic [2:0][3:0] o);
  localparam int A = 2;
  leaf #(.N(A + 1)) u (.o(o));
endmodule
