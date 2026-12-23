module leaf #(parameter int N = 2) (output logic [N-1:0][3:0] o);
  function automatic bit [N-1:0][3:0] z_f(int n);
    bit [N-1:0][3:0] r;
    r = '0;
    return r;
  endfunction
  localparam bit [N-1:0][3:0] M = z_f(N);
  assign o = M;
endmodule
module mid #(parameter int K = 1) (output logic [K*2-1:0][3:0] o);
  localparam int KK = K * 2;
  leaf #(.N(KK)) u (.o(o));
endmodule
module dut (output logic [5:0][3:0] o);
  localparam int A = 3;
  mid #(.K(A)) m (.o(o));
endmodule
