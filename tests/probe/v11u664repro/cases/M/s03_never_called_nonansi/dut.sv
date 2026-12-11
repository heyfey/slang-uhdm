module top(output logic o);
  function int g;
    input signed b;
    input unsigned c;
    g = b + c;
  endfunction
  assign o = 1'b0;
endmodule
