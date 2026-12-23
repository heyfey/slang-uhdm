module top(input logic [3:0] a, output logic [3:0] y);
  logic [3:0] A;
  assign A = 4'd7;
  function automatic logic [3:0] f(logic [3:0] x);
    localparam logic [3:0] A = 4'd1;
    logic [3:0] r;
    r = x + A;
    return r;
  endfunction
  assign y = f(a);
endmodule
