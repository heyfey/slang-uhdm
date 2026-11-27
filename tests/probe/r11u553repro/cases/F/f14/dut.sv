// part-select write into the return variable of a module function, two instances
module child (output logic [3:0] y);
  function automatic logic [3:0] f(logic [1:0] a);
    f[3:2] = a;
    f[1:0] = ~a;
  endfunction
  assign y = f(2'b10);
endmodule
module dut (output logic [3:0] y0, y1);
  child c0 (.y(y0));
  child c1 (.y(y1));
endmodule
