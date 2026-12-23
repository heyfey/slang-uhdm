module top(output logic [7:0] o);
  function automatic logic signed [7:0] f(int x);
    return x - 10;
  endfunction
  parameter P = f(3);
  assign o = P;
endmodule
