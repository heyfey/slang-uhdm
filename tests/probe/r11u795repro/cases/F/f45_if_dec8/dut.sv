module top(output logic [7:0] o);
  function automatic logic [7:0] f(int n);
    if (n > 1) return 8'd42;
    return 8'd05;
  endfunction
  assign o = f(2);
endmodule
