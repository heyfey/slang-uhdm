module top(output logic [7:0] o);
  function automatic logic [7:0] fn();
    enum logic [7:0] {F0 = 8'h3c, F1} fv;
    fv = F1;
    return fv;
  endfunction
  assign o = fn();
endmodule
