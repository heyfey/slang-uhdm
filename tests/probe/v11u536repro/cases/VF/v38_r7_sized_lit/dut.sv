module top #(parameter logic [7:0] N = 8'd3)(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x);
    localparam logic [N-8'd1:0] Q = '1;
    logic [7:0] r;
    r = x ^ Q;
    return r;
  endfunction
  assign y = f(a);
endmodule
