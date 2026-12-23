interface sub #(parameter int N = 1) ();
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [N-1:0][3:0] P = f(N);
  logic [N-1:0][3:0] v;
  assign v = P;
endinterface
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A)) u();
  assign y = u.v;
endmodule
