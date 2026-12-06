module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic logic [N-1:0][3:0] f(int n);
    logic [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam logic [N-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A)) u(.y(y));
endmodule
