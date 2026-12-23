module top(output logic [3:0] o);
  function automatic logic [3:0] f(int n);
    if (n > 1) return 4'd7;
    return 4'd5;
  endfunction
  assign o = f(2);
endmodule
