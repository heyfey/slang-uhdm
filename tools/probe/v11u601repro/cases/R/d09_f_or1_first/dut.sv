module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic int g(int n);
    bit [N-1:0][3:0] l;
    l = '1;
    return $bits(l);
  endfunction
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] k;
    k = '0;
    return k;
  endfunction
  function automatic bit [N-1:0][3:0] h2(bit [N-1:0][3:0] n);
    return n;
  endfunction
  localparam bit [N-1:0][3:0] Q = f(N) | 1;
  localparam bit [N-1:0][3:0] P = f(N);
  assign y = P | Q;
endmodule
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A)) u(.y(y));
endmodule
