module sub #(parameter int N = 3) (output logic [N-1:0][3:0] y, output logic [N-1:0][3:0] z);
  localparam int M = N * 1;
  function automatic bit [M-1:0][3:0] f(int n);
    bit [M-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [M-1:0][3:0] P = f(N);
  assign y = P;
  assign z = f(N);
endmodule
module dut(output logic [2:0][3:0] y1, z1);
  sub u1(.y(y1), .z(z1));
endmodule
