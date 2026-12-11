module top(input logic [15:0] d, output logic [15:0] o);
  logic [3:0] a [5:2];
  typedef logic [$high(a):0] t_t;
  localparam int H = $high(a);
  function automatic logic [$high(a):0] f(input logic [$high(a):$low(a)] v);
    return v;
  endfunction
  t_t x;
  assign x = d[$high(a):0];
  assign o = f(d[5:2]) + x + H;
endmodule
