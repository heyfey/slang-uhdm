module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [N-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module dut(output logic [0:0][3:0] y1, output logic [4:0][3:0] y2);
  localparam int B = 2 + 3;
  sub u0(.y(y1));
  sub #(.N(B)) u1(.y(y2));
endmodule
