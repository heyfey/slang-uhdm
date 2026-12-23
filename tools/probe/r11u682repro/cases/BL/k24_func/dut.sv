module top(output logic [7:0] wa);
  function automatic int f();
    return $bits(4'h1);
  endfunction
  assign wa = f();
endmodule
