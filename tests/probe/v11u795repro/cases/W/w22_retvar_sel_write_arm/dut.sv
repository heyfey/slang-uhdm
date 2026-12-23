module top(output logic [3:0] o);
  function automatic logic [3:0] pick(int k);
    pick = 4'b0000;
    if (k > 1) pick[2] = 1'b1;
  endfunction
  assign o = pick(2);
endmodule
