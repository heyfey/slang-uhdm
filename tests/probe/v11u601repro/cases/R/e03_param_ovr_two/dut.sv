module sub #(parameter int N = 1, parameter bit [N-1:0][3:0] P = f(N)) (output logic [N-1:0][3:0] y);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  assign y = P;
endmodule
module dut(output logic [2:0][3:0] y1, output logic [4:0][3:0] y2);
  localparam int A = 1 + 2, B = 2 + 3;
  sub #(.N(A), .P(12'h5)) u1(.y(y1));
  sub #(.N(B)) u2(.y(y2));
endmodule
