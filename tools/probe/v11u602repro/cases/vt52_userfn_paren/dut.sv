module top(output logic o);
  function automatic int fw(int x); return x; endfunction
  localparam bit [(fw(1)):0] P = 2'b01;
  assign o = P[0];
endmodule
