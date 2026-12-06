module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic int g(int n);
    bit [N-1:0][3:0] l;
    l = '1;
    return $bits(l);
  endfunction
  localparam int W = $clog2(g(N));
  assign y = W;
endmodule
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A)) u(.y(y));
endmodule
