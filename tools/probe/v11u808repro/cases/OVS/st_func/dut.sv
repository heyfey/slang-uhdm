module top(output logic [3:0] o);
  function automatic logic [3:0] f();
    return 2'b11 + 2'b01;
  endfunction
  assign o = f();
endmodule
