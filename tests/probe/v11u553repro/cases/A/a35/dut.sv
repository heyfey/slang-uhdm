// select read of a formal and of a wider-than-return part
module dut (output logic [5:0] y);
  function automatic logic [5:0] f(logic [11:0] v);
    return v[11:4];
  endfunction
  assign y = f(12'hABC);
endmodule
