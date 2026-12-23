// control: whole assignment from a select-free expression
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(int unsigned v);
    logic [3:0] t;
    t = v + 1;
    return t;
  endfunction
  assign y = f(4);
endmodule
