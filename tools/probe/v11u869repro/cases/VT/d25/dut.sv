module top(input logic [7:0] a, output logic z);
  function automatic logic [7:0] f(logic [7:0] x);
    return x + 8'd1;
  endfunction
  assign z = a inside {[f(8'd99) : 8'd200]};
endmodule
