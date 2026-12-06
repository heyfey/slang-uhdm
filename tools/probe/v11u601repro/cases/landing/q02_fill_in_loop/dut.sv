module leaf #(parameter int N = 2) (output logic [N-1:0][7:0] o);
  function automatic bit [N-1:0][7:0] acc_f(int n);
    bit [N-1:0][7:0] acc;
    for (int i = 0; i < 2; i++) acc = '0;
    return acc;
  endfunction
  localparam bit [N-1:0][7:0] M = acc_f(N);
  assign o = M;
endmodule
module dut (output logic [2:0][7:0] o);
  localparam int A = 2;
  leaf #(.N(A + 1)) u (.o(o));
endmodule
