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
  function automatic int h(int n);
    return n;
  endfunction
  typedef logic [g(N)-1:0] t_t;
  t_t z;
  assign z = '0;
  assign y = z;
endmodule
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A)) u(.y(y));
endmodule
