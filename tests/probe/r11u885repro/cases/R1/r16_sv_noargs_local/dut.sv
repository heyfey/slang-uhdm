module top(input logic [7:0] a, output logic [7:0] o);
  assign o = a & f();
  function automatic logic [7:0] f();
    logic [7:0] t;
    logic [7:0] u;
    t = 8'd3;
    u = 8'd5;
    t = t | u;
    return t;
  endfunction
endmodule
