module sub #(parameter int N = 3) (output logic [N-1:0][3:0] y, output logic [N-1:0][3:0] z);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [N-1:0][3:0] P = f(N);
  assign y = f(N);
  assign z = P;
endmodule
module dut(output logic [4:0][3:0] y1, output logic [4:0][3:0] z1);
  localparam int B = 2 + 3;
  sub #(.N(B)) u(.y(y1), .z(z1));
endmodule
