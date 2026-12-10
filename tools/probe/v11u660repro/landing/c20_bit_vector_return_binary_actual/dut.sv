module top(output logic [31:0] o);
  function automatic bit [3:0] f(bit [3:0] a, bit [3:0] b = 4'b0011);
    return a ^ b;
  endfunction
  assign o = f(4'b0101);
endmodule
