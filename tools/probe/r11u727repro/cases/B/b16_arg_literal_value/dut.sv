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
  localparam bit [N-1:0][15:0] SUB = {16'd0,16'd0,16'd0,16'd0,16'd5};
  localparam bit [N-1:0][15:0] OFF = g(SUB);
  assign s0 = SUB[0];
  assign o0 = OFF[0];
endmodule
