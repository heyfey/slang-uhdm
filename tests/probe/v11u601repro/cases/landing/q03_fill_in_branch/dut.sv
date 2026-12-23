module leaf #(parameter int N = 2) (output logic [N-1:0][7:0] o);
  function automatic bit [N-1:0][7:0] sel_f(int n);
    bit [N-1:0][7:0] r;
    if (n > 1) r = '1;
    else r = '0;
    return r;
  endfunction
  localparam bit [N-1:0][7:0] M = sel_f(N);
  assign o = M;
endmodule
module dut (output logic [2:0][7:0] o);
  localparam int A = 2;
  leaf #(.N(A + 1)) u (.o(o));
endmodule
