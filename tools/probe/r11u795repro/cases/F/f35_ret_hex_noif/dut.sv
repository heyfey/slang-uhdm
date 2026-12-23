module top(output logic [7:0] o);
  function automatic logic [7:0] f(int n);
    return 8'h2a;
  endfunction
  assign o = f(2);
endmodule
