module top(output logic [3:0] o);
  function automatic logic [3:0] fn();
    enum logic [1:0] {FL0, FL1} [1:0] fa = '1, fb = '0;
    return fa | fb;
  endfunction
  assign o = fn();
endmodule
