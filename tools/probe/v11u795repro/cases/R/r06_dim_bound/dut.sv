module top(output logic [pick(2):0] o);
  function automatic int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  assign o = '0;
endmodule
