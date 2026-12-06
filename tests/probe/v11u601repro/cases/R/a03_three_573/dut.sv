module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [N-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module dut(output logic [2:0][3:0] y1, output logic [4:0][3:0] y2, output logic [6:0][3:0] y3);
  localparam int A = 1 + 2, B = 2 + 3, C = 3 + 4;
  sub #(.N(B)) u2(.y(y2));
  sub #(.N(C)) u3(.y(y3));
  sub #(.N(A)) u1(.y(y1));
endmodule
