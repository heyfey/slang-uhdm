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
  typedef enum int {E0 = g(N), E1} e_t;
  assign y = E0;
endmodule
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(3)) u(.y(y));
endmodule
