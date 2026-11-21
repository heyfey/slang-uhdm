module top(output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] a, b);
    return a ^ b;
  endfunction
  assign o = f(8'd3, 8'd5);
endmodule
