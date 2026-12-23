module top(output logic [15:0] o);
  function automatic logic [15:0] pick(int k);
    if (k > 1) return "ab";
    return "cd";
  endfunction
  assign o = pick(2);
endmodule
