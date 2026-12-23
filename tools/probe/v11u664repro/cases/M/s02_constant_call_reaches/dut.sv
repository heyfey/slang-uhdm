module top(output logic [31:0] o);
  function automatic int f(input signed b, input unsigned c);
    return b + c;
  endfunction
  localparam int P = f(1, 0);
  assign o = P;
endmodule
