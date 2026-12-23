module top(output logic [3:0] o);
  let A = 1;
  function automatic logic [3:0] f();
    return A();
  endfunction
  assign o = f();
endmodule
