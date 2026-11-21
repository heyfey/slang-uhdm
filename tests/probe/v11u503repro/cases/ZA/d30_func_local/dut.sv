module top(output logic [7:0] o);
  function automatic logic [7:0] f();
    logic [7:0] l = 4'bx1;
    return l;
  endfunction
  assign o = f();
endmodule
