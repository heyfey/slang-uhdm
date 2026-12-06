module leaf #(parameter int N = 2) (output logic [N+1:0] o);
  function automatic logic [N+1:0] w_f(int n);
    logic [N+1:0] r;
    r = '1;
    return r;
  endfunction
  localparam logic [N+1:0] M = w_f(N);
  assign o = M;
endmodule
module dut (output logic [6:0] o);
  localparam int A = 4;
  leaf #(.N(A + 1)) u (.o(o));
endmodule
