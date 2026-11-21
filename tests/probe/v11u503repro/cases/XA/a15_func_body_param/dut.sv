module top(output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] a, b);
    return a ^ b;
  endfunction
  localparam logic [7:0] L = f(8'd3, 8'd5);
  assign o = L;
endmodule
