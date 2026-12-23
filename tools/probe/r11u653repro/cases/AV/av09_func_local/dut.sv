module top(output logic [7:0] w);
  function automatic logic [7:0] f();
    enum logic [7:0] { A = 8'h3c, B = 8'h01 } e;
    e = A;
    return e;
  endfunction
  assign w = f();
endmodule
