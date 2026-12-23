module top(output logic [3:0] o);
  function automatic logic [3:0] pick(int k);
    if (k > 1) return 4'b10x1;
    return 4'b0101;
  endfunction
  assign o = pick(2);
endmodule
