module top(output logic [3:0] o);
  function automatic logic [3:0] f();
    return 4'd5;
  endfunction
  assign o = f();
endmodule
