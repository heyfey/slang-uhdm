module sub #(parameter int N = 1, parameter bit [N-1:0][3:0] P = f(N)) (output logic [N-1:0][3:0] y);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  assign y = f(N) | P;
endmodule
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A), .P(12'h5)) u(.y(y));
endmodule
