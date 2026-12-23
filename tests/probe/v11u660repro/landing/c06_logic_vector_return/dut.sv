module top(output logic [31:0] o);
  function automatic logic [7:0] f(logic [7:0] a, logic [7:0] b = 8'd3);
    return a + b;
  endfunction
  assign o = f(8'd2);
endmodule
