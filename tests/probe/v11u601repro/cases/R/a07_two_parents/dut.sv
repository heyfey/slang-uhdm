module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  function automatic bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
  localparam bit [N-1:0][3:0] P = f(N);
  assign y = P;
endmodule
module wa(output logic [4:0][3:0] y);
  localparam int B = 2 + 3;
  sub #(.N(B)) u(.y(y));
endmodule
module wb(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A)) u(.y(y));
endmodule
module dut(output logic [4:0][3:0] y1, output logic [2:0][3:0] y2);
  wa a(.y(y1));
  wb b(.y(y2));
endmodule
