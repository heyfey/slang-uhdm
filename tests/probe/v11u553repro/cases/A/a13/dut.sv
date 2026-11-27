// packed 2-D array local, element writes
module dut (output logic [7:0] y);
  function automatic logic [1:0][3:0] f(logic [3:0] a);
    logic [1:0][3:0] d;
    d[1] = a;
    d[0] = ~a;
    return d;
  endfunction
  assign y = f(4'b1010);
endmodule
