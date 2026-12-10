module top(output logic [3:0] w);
  function automatic enum logic [1:0] { A, B } [1:0] f();
    return '0;
  endfunction
  assign w = f();
endmodule
