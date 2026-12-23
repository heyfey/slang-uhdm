module top(output logic [3:0] o);
  function automatic logic [3:0] f(int n);
    return '1;
  endfunction
  assign o = f(2);
endmodule
