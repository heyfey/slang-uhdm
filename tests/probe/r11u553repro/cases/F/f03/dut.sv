// part-select Lhs writes of a local, the local returned
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(logic [1:0] a);
    logic [3:0] d;
    d[3:2] = a;
    d[1:0] = 2'b01;
    return d;
  endfunction
  assign y = f(2'b10);
endmodule
