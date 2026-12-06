class C #(parameter int N = 1);
  static function bit [N-1:0][3:0] f(int n);
    bit [N-1:0][3:0] l;
    l = '0;
    return l;
  endfunction
endclass
module sub #(parameter int N = 1) (output logic [N-1:0][3:0] y);
  localparam bit [N-1:0][3:0] P = C#(N)::f(N);
  assign y = P;
endmodule
module dut(output logic [2:0][3:0] y);
  localparam int A = 1 + 2;
  sub #(.N(A)) u(.y(y));
endmodule
