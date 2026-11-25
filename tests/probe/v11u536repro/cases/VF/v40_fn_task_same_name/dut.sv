module top(input logic [3:0] a, output logic [3:0] y, z);
  function automatic logic [3:0] f(logic [3:0] x);
    localparam int A = 1;
    logic [A:0] q;
    q = x[A:0];
    return x + q;
  endfunction
  task automatic t(input logic [3:0] x, output logic [3:0] o);
    localparam int A = 2;
    o = x + A;
  endtask
  assign y = f(a);
  always_comb t(a, z);
endmodule
