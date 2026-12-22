module top(output logic [7:0] o);
  function automatic logic [7:0] f(int n);
    if (n > 1) return 8'h2a;
    return 8'h05;
  endfunction
  assign o = f(2);
endmodule
