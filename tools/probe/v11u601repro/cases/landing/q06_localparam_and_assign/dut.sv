module leaf #(parameter int N = 2) (output logic [N-1:0][3:0] o, o2);
  function automatic bit [N-1:0][3:0] z_f(int n);
    bit [N-1:0][3:0] r;
    r = '0;
    return r;
  endfunction
  localparam bit [N-1:0][3:0] M = z_f(N);
  assign o = M;
  assign o2 = z_f(1);
endmodule
module dut (output logic [2:0][3:0] o, o2);
  localparam int A = 2;
  leaf #(.N(A + 1)) u (.o(o), .o2(o2));
endmodule
