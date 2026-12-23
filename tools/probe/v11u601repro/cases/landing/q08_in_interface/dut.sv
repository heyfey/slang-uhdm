interface bus_if #(parameter int N = 2);
  function automatic bit [N-1:0][3:0] z_f(int n);
    bit [N-1:0][3:0] r;
    r = '0;
    return r;
  endfunction
  localparam bit [N-1:0][3:0] M = z_f(N);
  logic [N-1:0][3:0] d;
  assign d = M;
endinterface
module dut (output logic [2:0][3:0] o);
  localparam int A = 2;
  bus_if #(.N(A + 1)) b ();
  assign o = b.d;
endmodule
