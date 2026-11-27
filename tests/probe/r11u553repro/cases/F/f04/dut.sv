// indexed part-select read of a local returned
module dut (output logic [3:0] y);
  function automatic logic [3:0] f(int unsigned v);
    logic [7:0] t;
    t = v;
    return t[2 +: 4];
  endfunction
  assign y = f(8'hA5);
endmodule
