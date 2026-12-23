module top(output logic o);
  function automatic logic fp();
    localparam bit [1:-1] P = 3'b101;
    return P[0];
  endfunction
  assign o = fp();
endmodule
