module dut (output logic [15:0] s0, output logic [15:0] o0);
  localparam int N = 5;
  function automatic bit [N-1:0][15:0] f(int n);
    bit [N-1:0][15:0] l;
    l = '0;
    l[0] = 16'(n);
    return l;
  endfunction
  function automatic bit [N-1:0][15:0] g(bit [N-1:0][15:0] s);
    return s;
  endfunction
  localparam bit [N-1:0][15:0] SUB = f(N);
  localparam bit [N-1:0][15:0] OFF = g(SUB);
  assign s0 = SUB[0];
  localparam int R = OFF[0];
  assign o0 = R;
endmodule
