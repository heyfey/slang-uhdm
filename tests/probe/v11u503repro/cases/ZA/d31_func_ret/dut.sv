module top(output logic [7:0] o);
  function automatic logic [7:0] f();
    return 4'bx1;
  endfunction
  assign o = f();
endmodule
